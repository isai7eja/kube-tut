# kube-tut

Kubernetes learning examples: a small FastAPI container, a Kubernetes ecommerce stack, and an Argo CD deployment for a demo store.

## Examples

- `kubetut_image/` — FastAPI app with `/health`, `/crash`, and `/do-nothing` endpoints and a Dockerfile.
- `k8_cluster_ecommerce/` — Kubernetes manifests for a backend, PostgreSQL, Redis, configuration, and ingress. `init.sh` applies the ConfigMap, database, cache, and backend resources. `clean.sh` deletes those resources.
- `argo_cd_playground/` — separate FastAPI frontend, backend, and data services, each with a Dockerfile and GitLab CI configuration. `amazon-cd/dev/` contains the Kustomize resources for Argo CD.

## Requirements

- Docker
- `kubectl` configured for a Kubernetes cluster
- Argo CD for the GitOps example

## Kubernetes example

Run the scripts from the `k8_cluster_ecommerce` directory:

```sh
cd k8_cluster_ecommerce
chmod +x init.sh clean.sh
./init.sh
```

To remove the resources created by the script:

```sh
./clean.sh
```

The scripts apply or delete the database, cache, backend, and ConfigMap manifests. The ingress manifest is present separately and is not included in `init.sh`.

## Argo CD example

The app manifests and Kustomize configuration are under `argo_cd_playground/amazon-cd/dev/`. The application source directories are `amazon-frontend/`, `amazon-backend/`, and `amazon-db/`. Build and deploy them through the configured CI and Argo CD setup for your environment.

## Notes

These are learning examples. Review the manifests and replace demo configuration, credentials, image references, and namespaces before using them in a shared or production cluster.
