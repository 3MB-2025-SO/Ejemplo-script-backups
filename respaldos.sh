#!/bin/bash 

DIRECTORIO_DESTINO="/root/respaldos"
CLAVE_SSH="~/respalditos" # Esto generarlo con ssh-keygen y copiarlo al servidor, SIN PASSPHRASE
IP_DESTINO="172.16.165.128"
USUARIO_DESTINO="root" 
USUARIO_MYSQL="root"
PASSWORD_MYSQL="root"
NOMBRE_BASE="bituruguay"
ARCHIVO_RESPALDO=/tmp/${NOMBRE_BASE}_$(date +"%Y%m%d-%H%M%S").sql.gz


mysqldump -u $USUARIO_MYSQL \
    -h 127.0.0.1 \
    -p$PASSWORD_MYSQL \
    $NOMBRE_BASE | gzip > $ARCHIVO_RESPALDO

scp -i $CLAVE_SSH \
    $ARCHIVO_RESPALDO \
    $USUARIO_DESTINO@$IP_DESTINO:$DIRECTORIO_DESTINO

rm -rf $ARCHIVO_RESPALDO
