{{/*
Provide a PVC based on service and persistence values

Usage: include "alfresco-common.data_volume" $

Required keys of the passed context:
  - service.name: used to build the PVC name
  - persistence: the chart's persistence block. When it is empty or missing no
    volume source is rendered, so callers must always pass the complete block.

*/}}
{{- define "alfresco-common.data_volume" -}}
- name: data
{{- $svc_name := .service.name }}
{{- with .persistence }}
{{- if .enabled }}
{{- $sc_name := .storageClass | default "default" }}
  persistentVolumeClaim:
    claimName: >-
      {{ .existingClaim | default (printf "%s-%s-pvc" $svc_name $sc_name ) }}
{{- else }}
  emptyDir:
    sizeLimit: {{ .baseSize | default "20Gi" | quote }}
{{- end }}
{{- end }}
{{- end -}}

{{- define "data_volume" -}}
{{- template "alfresco-common.data_volume" . }}
{{- end -}}

{{/*
Provide a PVC based on service and persistence values

Usage: include "alfresco-common.component_pvc" $

Required keys of the passed context:
  - service.name: used to build the PVC name
  - persistence: the complete persistence block of the component, it must
    define accessModes (a PVC needs at least one)
Optional keys:
  - global.persistence.annotations: merged into the PVC annotations, the ones
    set in persistence.annotations take precedence

The helper does not check persistence.enabled nor persistence.existingClaim.
Callers must only include it when no existingClaim is set, e.g.:

  {{- if and .Values.persistence.enabled (not .Values.persistence.existingClaim) }}
  {{ include "alfresco-common.component_pvc" (dict "service" .Values.service "persistence" .Values.persistence "global" .Values.global) }}
  {{- end }}

*/}}
{{- define "alfresco-common.component_pvc" -}}
{{ $svc_name := .service.name }}
{{- $globalAnnotations := dict }}
{{- if hasKey . "global" }}
  {{- if hasKey .global "persistence" }}
    {{- if hasKey .global.persistence "annotations" }}
      {{- $globalAnnotations = .global.persistence.annotations }}
    {{- end }}
  {{- end }}
{{- end }}
{{- with .persistence }}
{{- $sc_name := .storageClass | default "default" -}}
---
kind: PersistentVolumeClaim
apiVersion: v1
metadata:
  name: {{ printf "%s-%s-pvc" $svc_name $sc_name }}
  {{- $mergedAnnotations := merge (dict) (.annotations | default dict) $globalAnnotations }}
  {{- with $mergedAnnotations }}
  annotations:
    {{- toYaml . | nindent 4 }}
  {{- end }}
spec:
  {{- if .storageClass }}
  storageClassName: {{ .storageClass | quote }}
  {{- end }}
  {{- if .accessModes }}
  accessModes:
  {{- range .accessModes }}
    - {{ . }}
  {{- end }}
  {{- end }}
  volumeMode: {{ .volumeMode | default "Filesystem" }}
  resources:
    requests:
      storage: {{ .baseSize | default "20Gi" | quote }}
{{- end }}
{{- end -}}

{{- define "component_pvc" -}}
{{- template "alfresco-common.component_pvc" . }}
{{- end -}}
