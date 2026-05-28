# Utilizar la imagen oficial y ligera de Nginx basada en Alpine Linux
FROM nginx:alpine

# Copiar el simulador de trading para que sea el archivo index.html por defecto
COPY guia_trading.html /usr/share/nginx/html/index.html

# Exponer el puerto 80 dentro del contenedor
EXPOSE 80

# Nginx se inicia automáticamente por defecto en la imagen base, no es necesario un CMD explícito
