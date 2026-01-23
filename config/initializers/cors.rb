Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins "*" # En producción cámbialo por tu dominio wjorellano.com
    resource "*",
      headers: :any,
      methods: [:get, :post, :put, :patch, :delete, :options, :head]
  end
end
