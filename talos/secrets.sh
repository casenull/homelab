#!/usr/bin/env bash
cat <<EOF | op inject
cluster:
  id: op://lab/talos/CLUSTER_ID
  secret: op://lab/talos/CLUSTER_SECRET
secrets:
  bootstraptoken: op://lab/talos/CLUSTER_TOKEN
  secretboxencryptionsecret: op://lab/talos/CLUSTER_SECRETBOXENCRYPTIONSECRET
trustdinfo:
  token: op://lab/talos/MACHINE_TOKEN
certs:
  etcd:
    crt: op://lab/talos/CLUSTER_ETCD_CA_CRT
    key: op://lab/talos/CLUSTER_ETCD_CA_KEY
  k8s:
    crt: op://lab/talos/CLUSTER_CA_CRT
    key: op://lab/talos/CLUSTER_CA_KEY
  k8saggregator:
    crt: op://lab/talos/CLUSTER_AGGREGATORCA_CRT
    key: op://lab/talos/CLUSTER_AGGREGATORCA_KEY
  k8sserviceaccount:
    key: op://lab/talos/CLUSTER_SERVICEACCOUNT_KEY
  os:
    crt: op://lab/talos/MACHINE_CA_CRT
    key: op://lab/talos/MACHINE_CA_KEY
EOF
# Yes, I know that 1Password has documents.
