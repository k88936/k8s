kubectl -n rustfs-system create token rustfs-operator-console --duration=24h

echo "localhost:19090"

kubectl -n rustfs-system port-forward --address 0.0.0.0 svc/rustfs-operator-console 19090:9090

