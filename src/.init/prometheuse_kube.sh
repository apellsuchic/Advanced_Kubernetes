git clone https://github.com/prometheus-operator/kube-prometheus.git
sudo k3s kubectl create namespace monitoring
cd kube-prometheus/
# Create the namespace and CRDs, and then wait for them to be available before creating the remaining resources
sudo k3s kubectl create -f manifests/setup

# Wait until the "servicemonitors" CRD is created. The message "No resources found" means success in this context.
until kubectl get servicemonitors --all-namespaces ; do date; sleep 1; echo ""; done

sudo k3s kubectl create -f manifests/
