# CyberChef on UDS

CyberChef packaged for air-gapped deployment on UDS (Unicorn Delivery Service).

## What it does

- Runs CyberChef as a non-root container (UID 101) on a minimal Alpine base
- Deploys with a hand-written Helm chart with a hardened security context
- Ships as a Zarf package that installs with no internet access
- Uses a UDS Package resource to expose the app through the Istio gateway with Keycloak SSO

## Build and deploy

```bash
./fetch-cyberchef.sh
docker build -t cyberchef:11.7.0 .
uds zarf package create . --confirm
uds zarf package deploy zarf-package-cyberchef-amd64-0.4.0.tar.zst --confirm
```

Then open https://cyberchef.uds.dev and log in.

## Lessons learned

- The Zarf agent rewrites image references to its in-cluster registry
- Let Zarf create the namespace, or pods lack the registry pull secret
- A missing Service causes no error until something depends on it (503 at the gateway)
