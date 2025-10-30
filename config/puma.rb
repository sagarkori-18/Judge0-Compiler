threads_count = Integer(ENV.fetch("RAILS_MAX_THREADS", "5"))
threads threads_count, threads_count

port Integer(ENV.fetch("PORT", "2358"))
environment ENV.fetch("RAILS_ENV", "production")

w = Integer(ENV.fetch("RAILS_SERVER_PROCESSES", "1"))
if w > 1
  workers w
  preload_app!
end

plugin :tmp_restart
