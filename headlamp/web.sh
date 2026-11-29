kubectl create token headlamp --namespace headlamp
echo "http://localhost:8081"
kubectl port-forward --address 0.0.0.0 -n headlamp service/headlamp 8081:80
