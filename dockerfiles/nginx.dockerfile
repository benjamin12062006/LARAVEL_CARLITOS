FROM nginx:latest
# Este Dockerfile configura el directorio de trabajo para los archivos de configuración de Nginx,
# copia el archivo de configuración personalizado 'nginx.conf' desde el contexto de construcción,
# y lo renombra a 'default.conf' para que Nginx lo utilice como configuración principal.

WORKDIR /etc/nginx/conf.d

COPY nginx/nginx.conf . 
# copiamos nginx.conf para el 
RUN mv nginx.conf default.conf

WORKDIR /var/www/html

COPY backend/ .
