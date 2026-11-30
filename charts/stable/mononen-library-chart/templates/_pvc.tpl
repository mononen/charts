{{/*
PersistentVolumeClaim template
Renders one PVC from components.<name>.persistentVolumeClaims (context key "pvc")
*/}}
{{- define "common.pvc.tpl" -}}
{{- $pvc := .pvc }}
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: {{ $pvc.name }}
  namespace: {{ include "common.namespace" . }}
  labels:
    {{- include "common.labels" . | nindent 4 }}
spec:
  accessModes:
    {{- toYaml ($pvc.accessModes | default (list "ReadWriteOnce")) | nindent 4 }}
  {{- if $pvc.storageClassName }}
  storageClassName: {{ $pvc.storageClassName }}
  {{- end }}
  resources:
    requests:
      storage: {{ required "persistentVolumeClaims[].size is required" $pvc.size }}
{{- end }}
