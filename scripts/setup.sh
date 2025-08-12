#!/bin/sh

# Attendre que MinIO démarre
sleep 5

# Ajouter l'hôte MinIO (alias "minio")
mc alias set myminio http://minio:9000 admin password123

# Créer le bucket
mc mb myminio/ecommerce-bucket

# Rendre le bucket public
mc anonymous set public myminio/ecommerce-bucket
