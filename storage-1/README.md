## pv
```
pv-template pv.toml
```

## Cred

```shell
export RUSTFS_ACCESS_KEY=rustfsadmin
read -rsp 'RUSTFS_SECRET_KEY: ' RUSTFS_SECRET_KEY; echo
export RUSTFS_RPC_SECRET="$(openssl rand -base64 32)"

kubectl create secret generic rustfs-tenant-creds \
  --namespace=storage-1 \
  --from-literal=accesskey="$RUSTFS_ACCESS_KEY" \
  --from-literal=secretkey="$RUSTFS_SECRET_KEY" \
  --from-literal=rpc-secret="$RUSTFS_RPC_SECRET" \
  --dry-run=client -o yaml | kubectl apply -f -
```

echo
```
kubectl -n storage-1 get secret rustfs-tenant-creds \
     -o go-template='{{ range $k,$v := .data }}{{ $k }}={{ $v |
 base64decode }}{{ "\n" }}{{ end }}'
```

## Access

- S3 API: `https://storage1.k88936.top` (`tenant-1-io:9000`)
- S3 NodePort: `http://127.0.0.1:30901` (`tenant-1-io-nodeport:9000`, fixed)
