require "redis"

REDIS = Redis.new(
  url: ENV.fetch("REDIS_URL") { "redis://localhost:6379/0" },
  connect_timeout: 5,
  read_timeout: 2,
  write_timeout: 2,
  reconnect_attempts: 1
)
