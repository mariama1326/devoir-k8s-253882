#!/usr/bin/env bash
read -s -p "Mot de passe PostgreSQL : " MDP; echo
kubectl create secret generic db-secret -n ex-253882 \
  --from-literal=POSTGRES_USER=isi \
  --from-literal=POSTGRES_PASSWORD="$MDP" \
  --from-literal=POSTGRES_DB=isi_253882
