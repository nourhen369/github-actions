# Utilise l’image de base alpine:latest
FROM alpine:latest

# Installer nginx
RUN apk update && apk add --no-cache nginx

# Créer le dossier web root puis ajouter index.html
RUN mkdir -p /usr/share/nginx/html

# Créer le fichier index.html
RUN echo 'Application Deployed via Terraform IaC!' > /usr/share/nginx/html/index.html

# Exposer le port 80
EXPOSE 80

# Lancer nginx au démarrage (en mode non-daemon)
CMD ["nginx", "-g", "daemon off;"]
