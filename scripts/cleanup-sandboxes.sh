#!/usr/bin/env bash
set -euo pipefail

echo "Scanning for completed ephemeral AI sandboxes..."
for ns in $(kubectl get ns -l purpose=ai-agent-isolation -o jsonpath='{.items[*].metadata.name}'); do
  echo "Tearing down ephemeral namespace: $ns"
  kubectl delete namespace "$ns" --wait=false
done
