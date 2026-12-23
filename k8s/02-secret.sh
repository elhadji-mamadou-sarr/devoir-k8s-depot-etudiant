#!/usr/bin/env bash
read -s -p "Mot de passe PostgreSQL : " PW; echo
kubectl -n ex-411242125 create secret generic db-secret \
  --from-literal=POSTGRES_USER=isi \
  --from-literal=POSTGRES_PASSWORD="$PW" \
  --from-literal=POSTGRES_DB=isi_411242125 \
  --dry-run=client -o yaml | kubectl apply -f -