sudo k3s kubectl apply -f .init/configMap.yaml
sudo k3s kubectl apply -f .init/Volume_for_db.yaml
sudo k3s kubectl apply -f .init/issur.yaml
bash .init/secrets.sh
sudo k3s kubectl apply -f .init/s21_app.yaml

