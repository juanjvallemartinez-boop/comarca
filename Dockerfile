# Imagen base: nginx sobre Alpine Linux (muy ligera)
FROM nginx:alpine

# Metadatos de la imagen
LABEL maintainer="sauron" \
      description="P12 - Web de La Comarca" \
      version="1.0"

# Variable que solo existe durante la construcción
ARG VERSION=1.0

# Variables de entorno dentro del contenedor
ENV APP_VERSION=${VERSION} \
    TZ=Europe/Madrid

# Instalar paquetes: zona horaria y curl (para el healthcheck)
RUN apk add --no-cache tzdata curl

# Carpeta de trabajo
WORKDIR /usr/share/nginx/html

# Borrar la web por defecto de nginx
RUN rm -f index.html 50x.html

# Copiar nuestra web dentro de la imagen
COPY index.html .

# Documentar el puerto que usa el contenedor
EXPOSE 80

# Comprobar cada 30 s que la web responde
HEALTHCHECK --interval=30s --timeout=3s CMD curl -f http://localhost/ || exit 1

# Comando que se ejecuta al arrancar el contenedor
CMD ["nginx", "-g", "daemon off;"]
