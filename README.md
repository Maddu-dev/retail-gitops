# retail-gitops

The single source of truth for what runs in the cluster: Helm charts, per-environment
values, ArgoCD Applications, the ESO secret store, and the in-cluster dev data plane.

![GitOps](docs/images/gitops-flow.png)

## Layout

```javascript
charts/<svc>/          # one chart per service (podSpec template reuse across envs)
envs/{dev,stage,prod}/ # one values file per service per env — image tags land here
argocd/                # root.yaml (app-of-apps) + apps/ (20 child Applications)
platform/              # ESO ClusterSecretStore · dev-deps Helm manifests
.github/workflows/     # chart-ci: lint + template + kubeconform + per-env greps
```

## Chart design

- `templates/podspec.yaml` defines the pod spec once (`define "<svc>.podSpec"`); Deployment
(dev) and Rollout (stage/prod) both include it — env contracts can't drift between modes.
- Blue-green via **Argo Rollouts**: active/preview Services, `AnalysisTemplate`
(pre-promotion), stage auto-promotes, prod requires a human (`autoPromotionEnabled: false`).
- Secrets: plain Secret in dev; **ESO ExternalSecret** in prod — one contract, two providers.
- `ci/all-enabled.yaml` renders every optional resource so chart-ci exercises the whole
surface; validation is `helm lint` + `kubeconform -strict` against the CRDs catalog.

## Promotion flow

CI pushes an image → promotion job bumps the tag in `envs/dev/<svc>.yaml` → this repo's
chart-ci validates the render → ArgoCD (selfHeal, automated sync) converges the cluster.
Stage/prod = PRs into `envs/stage|prod/` with human review.

## Secrets chain

Terraform → Secrets Manager → ESO → Kubernetes Secret → pod. Keys match the
`RETAIL_*` env contract per service. Dev data-plane passwords are deliberately known
(dev-only, non-prod) and mirror the dev-deps Helm values.

## Status

✅ 5 charts × 3 envs · chart-ci green · 16 ArgoCD Applications · dev-deps bundle
(postgres, rabbitmq, redis, dynamodb-local) managed in-cluster for ~$0 dev data services.