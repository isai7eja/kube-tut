echo "Deleting config map"
kubectl delete -f config-map.yaml

echo "Deleting db deployment and service"
kubectl delete -f postgres/db-depl.yaml
kubectl delete -f postgres/db-service.yaml

echo "Deleting cache deployment and service"
kubectl delete -f redis/cache-depl.yaml
kubectl delete -f redis/cache-service.yaml

echo "Deleting backend deployment and service"
kubectl delete -f backend/backend-depl.yaml
kubectl delete -f backend/backend-service.yaml