FROM nginx:1.30-alpine

# Copiamos el sitio estático al directorio público de Nginx.
COPY site/ /usr/share/nginx/html/

EXPOSE 80
