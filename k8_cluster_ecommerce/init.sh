
echo "Creating config map"
kubectl apply -f config-map.yaml

echo "Creating db depl and service"
kubectl apply -f postgres/db-depl.yaml
kubectl apply -f postgres/db-service.yaml

echo "Creating db depl and service"
kubectl apply -f redis/cache-depl.yaml
kubectl apply -f redis/cache-service.yaml

echo "Creating backend depl and service"
kubectl apply -f backend/backend-depl.yaml
kubectl apply -f backend/backend-service.yaml
