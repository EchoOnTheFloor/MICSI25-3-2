# 1. Image bookworm-slim
FROM debian:bookworm-slim

# 2. Avoir des metadata
LABEL maintainer="ton-nom@example.com"
LABEL version="118.218"
LABEL description="Stack LAMP (Apache/PHP) personnalisée"

# 3. Avoir un environnement non interactive
ENV DEBIAN_FRONTEND=noninteractive

# 4. Installer les paquets nécessaires à la mise en place dʼune stack LAMP (Apache et PHP)
RUN apt-get update
RUN apt-get install -y apache2
RUN apt-get install -y php
RUN apt-get install -y libapache2-mod-php

# 5. Obtenir les logs
RUN ln -sf /dev/stdout /var/log/apache2/access.log
RUN ln -sf /dev/stderr /var/log/apache2/error.log

# 6. Définir un dossier de travail
WORKDIR /var/www/html

# 7. Supprimer la page par défaut
RUN rm index.html

# 8. Copier les fichiers locaux sur cette image
COPY info.php /var/www/html

# 9. Avoir un port dʼexposition
EXPOSE 80

CMD ["apachectl", "-D", "FOREGROUND"]
