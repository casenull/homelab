set lazy
set quiet
set default-list
set script-interpreter := ["bash", "-euo", "pipefail"]
set shell := ["bash", "-euo", "pipefail", "-c"]

# Run a debug pod on a node
debug-node node:
    kubectl debug node/{{ node }} -n kube-system -it --image=mirror.gcr.io/alpine:latest --profile=sysadmin
    kubectl delete pod -n kube-system -l app.kubernetes.io/managed-by=kubectl-debug --field-selector spec.nodeName={{ node }} --ignore-not-found

# Browse a PVC
browse-pvc namespace claim:
    kubectl run -n {{ namespace }} browse-pvc-{{ claim }} -it --rm --restart=Never \
        --image=mirror.gcr.io/alpine:latest \
        --overrides='{"spec":{"containers":[{"name":"browse-pvc-{{ claim }}","image":"mirror.gcr.io/alpine:latest","stdin":true,"tty":true,"command":["/bin/sh"],"workingDir":"/mnt","volumeMounts":[{"mountPath":"/mnt","name":"data"}]}],"volumes":[{"name":"data","persistentVolumeClaim":{"claimName":"{{ claim }}"}}]}}'
