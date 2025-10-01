# Use a small nginx image and serve the static site
FROM nginx:stable-alpine
# Copy site contents into nginx html directory
COPY . /usr/share/nginx/html
EXPOSE 80