Code the reproduces error reported in <https://github.com/kyverno/kyverno/issues/15863>.

Behavior tested on `v1.17.1`.

Start with an empty cluster eg:
```
minikube start --driver=kvm2 --memory=8000 --cpus=2 --disk-size=80000MB
```

Install kyverno:
```
helm repo add kyverno https://kyverno.github.io/kyverno/
helm repo update
helm install kyverno kyverno/kyverno -n kyverno --create-namespace
```

Create many namespaces by running `create-namespace.sh`.

Notice that no configmaps are created:
```
kubectl get configmaps -A | grep example
```

See in the logs:
```
kubectl logs deploy/kyverno-background-controller -nkyverno
```
errors like:
```
2026-04-14T12:42:20Z ERR github.com/kyverno/kyverno/pkg/policy/generate.go:34 > failed to create UR for generateExisting error="etcdserver: request is too large" logger=PolicyController/handleGenerate/generate-configmap-all-namespaces
2026-04-14T12:42:20Z ERR github.com/kyverno/kyverno/pkg/policy/policy_controller.go:426 > failed to updateUR on generate policy update error="etcdserver: request is too large" logger=PolicyController/syncPolicy
2026-04-14T12:42:20Z ERR github.com/kyverno/kyverno/pkg/policy/policy_controller.go:389 > failed to sync policy error="etcdserver: request is too large" key=kpol/generate-configmap-all-namespaces logger=PolicyController
```

