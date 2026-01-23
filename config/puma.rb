# Hilos: equilibrio entre rendimiento y memoria
max_threads_count = ENV.fetch("RAILS_MAX_THREADS") { 5 }
min_threads_count = ENV.fetch("RAILS_MIN_THREADS") { max_threads_count }
threads min_threads_count, max_threads_count

# Modo producción
environment ENV.fetch("RAILS_ENV") { "production" }

if ENV["RAILS_ENV"] == "production"
  # Comunicación con Nginx vía Socket
  bind "unix:///home/wjorellano/wjorellano-app/shared/sockets/puma.sock"

  # Archivos de control
  pidfile "/home/wjorellano/wjorellano-app/shared/pids/server.pid"
  state_path "/home/wjorellano/wjorellano-app/shared/pids/puma.state"
  
  # Redirección de logs para diagnóstico
  stdout_redirect "/home/wjorellano/wjorellano-app/shared/log/puma.stdout.log", 
                  "/home/wjorellano/wjorellano-app/shared/log/puma.stderr.log", 
                  true
else
  port ENV.fetch("PORT") { 3000 }
end

plugin :tmp_restart
