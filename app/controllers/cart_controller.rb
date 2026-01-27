class CartController < ActionController::API
  #cart obj
  #cart-items : [id, quantity, remark]
  #tip_amount
  #
  rescue_from StandardError, with: :invalid_params

  def checkout
    # debugger
    # items = JSON.parse(params[:cart_items], symbolize_names: true)[:items] # the items array #to symbolize or not to symbolize?
    validate_input params

    items = params[:cart_items][:items]
    items_expanded = get_items items #items array -> [{id, quan, rem}] return [{id,quan,name, remark, disc_cost}]
    outlet_charges = get_outlet_charges items_expanded #returns [{charge_id, name, amt}] 
    bill = get_bill(items_expanded, outlet_charges, tip_amount: params[:tip_amount])
    errors = get_error_body(items_expanded)
    render json: {
      cart: {
        items: items_expanded,
        outlet_service_charges: outlet_charges,
        bill: bill,
        errors: errors
      }
    }
  end

  def get_items(items_arr)
    items = []
    items_arr.each do |h|
      menu = get_data(table: Item, id: h[:id])
      menu.merge!("remark" => h[:remark])
      menu[:availability] = (menu[:quantity] >= h[:quantity] ? true : false)
      menu[:quantity] = h[:quantity]
      items << menu
    end
    items
  end

  def get_data(table: ,id: )
     data = REDIS.get(table.name + ":id" + id.to_s)

      if data.nil?
        #DB hit
        data = table.find(id).attributes.except("created_at", "updated_at").symbolize_keys
        key = table.name + ":id" + id.to_s
        REDIS.set(key, data.to_json)
        REDIS.expire(key, 10*60*60)#10 minutes
      else
        #Redis
        data = JSON.parse(data, symbolize_names: true)
      end
      data
  end

  def get_outlet_charges(items_arr)
    outlet_service_charges = []
    items_arr.each do |h|
      unless h[:availability]
        next
      end
      outlet_id = get_outlet_id(h[:id])
      # outlet_charges = REDIS.hgetall(get_redis_resc_name(str: "Outlet", id: outlet_id))
      outlet_charges = Fee.where(brand_id: h[:brand_id], outlet_id: outlet_id)#raises error instead of nil due to bang!

      # outlet_charges = Fee.where(outlet_id: outlet_id)
      
      outlet_charges.each_with_index do |fees, index|
        if outlet_service_charges[index].nil?
          outlet_service_charges << {}
          charge_hash = Charge.find(fees.charge_id).attributes.slice("name").symbolize_keys
          outlet_service_charges[index].merge!(charge_hash)
          outlet_service_charges[index][:amount] = 0
        end
        outlet_service_charges[index][:amount] = max(fees.amount.to_f, outlet_service_charges[index][:amount])
      end
    end
    # if you want to include them in outlet charges
    # ["cgst", "sgst"].each do |gst|
    #   outlet_service_charges.unshift({})
    #   gst_hash = Charge.find_by(name: gst).attributes.slice("name").symbolize_keys
    #   outlet_service_charges[0].merge!(gst_hash)
    # end
    outlet_service_charges
  end

=begin
  def get_bill(items, outlet_charges, tip_amount: 0)
    bill = Hash.new{|hash, key| hash[key] = 0}
    items.each do |item|
      # @bill[:items_total_price] += Menu.find(item[:id]).discounted_cost
      bill[:items_total_price] += get_data(Item, id: item[:id])[:discounted_cost].to_f if item[:availability]
    end

    outlet_charges.each do |charge|
      case charge[:name]
        when "cgst", "sgst"
          bill[:"GST & Tip"] += charge[:amount]
          charge[:amount] *= bill[:items_total_price]
          charge[:amount] /= 100
        else
          bill[:outlet_charges] += charge[:amount]
      end
    end

    bill[:"GST & Tip"] *= bill[:items_total_price]
    bill[:"GST & Tip"] /= 100
    bill[:"GST & Tip"] += tip_amount.to_f
    #logic to apply discount
    bill
  end
=end

  def get_bill(items, outlet_charges, tip_amount: 0)
    bill  = Hash.new{|hash,key| hash[key] = 0}
    items.each do |item|
      unless item[:availability]
        next
      end
      
      bill[:gross_total] += item[:quantity] * item[:discounted_cost]

      charges = Item.find(item[:id]).charges
      charges.each do |charge|
        case charge.evaluation_type
        when '%'
          tax_amount = (item[:quantity] * item[:discounted_cost]) * (charge.amount/100)
          bill[:"GST & Tip"] += tax_amount
        end
      end
    end
    outlet_charges << {
      name: "CGST",
      amount: bill[:"GST & Tip"]/2
    }
    outlet_charges << {
      name: "SGST",
      amount: bill[:"GST & Tip"]/2
    }
    bill
  end

  def get_error_body(items_arr)
    errors = []
    items_arr.each do |item|
      unless item[:availability]
        error = {
          product_id: item[:id],
          description: "Product Unavailable"
        }
        errors << error
      end
    end
    errors
  end

  def validate_input(cart_input)
    raise ArgumentError if cart_input.nil?
    raise ArgumentError if cart_input[:cart_items].nil? || cart_input[:tip_amount].nil?
    raise ArgumentError if cart_input[:cart_items][:items].nil?
    raise ApplicationErrors::ItemsLimitExceededError, "Cannot add more than 100 items" if cart_input[:cart_items][:items].size > 100
    item_count = 0
    cart_input[:cart_items][:items].each do |item|
      unless (item[:quantity].is_a?(Integer) &&
                item[:quantity] > 0 &&
                  item[:remark].is_a?(String))
      raise ArgumentError
      end
      item_count += item[:quantity]
      if(item_count > 100)
        raise ApplicationErrors::ItemsLimitExceededError, "Cannot add more than 100 items"
      end
    end
  end

  def invalid_params(exception)
    render json: {
      :error => exception.message
    }, status: :unprocessable_entity
  end

  def get_outlet_id(item_id)
    # order_id #for now
    brand = Item.find(item_id).brand
    brand.outlets.sample[:id]
  end

  def get_redis_resc_name(str:, id:)
    str + ":id:" + id.to_s
  end

  def max(a,b)
    a>b ? a : b
  end
end