{{/*
Render the ServiceAccount of a chart

Usage: include "alfresco-common.serviceaccount" (dict "context" $ "prefix" "alfresco-repository")

Takes a dict with:
  - context: the root context ($)
  - prefix: the prefix of the chart's own helpers, which must define
    "<prefix>.serviceAccountName" and "<prefix>.labels"

Values read from the context:
  - serviceAccount.create: nothing is rendered unless true
  - serviceAccount.annotations: optional, rendered when not empty
  - serviceAccount.automount: optional, automountServiceAccountToken is only
    rendered when the key is set, so false is rendered while unset or null is not

*/}}
{{- define "alfresco-common.serviceaccount" -}}
{{- $ctx := required "alfresco-common.serviceaccount needs the root context as context" .context }}
{{- $prefix := required "alfresco-common.serviceaccount needs the prefix of the chart helpers as prefix" .prefix }}
{{- with $ctx.Values.serviceAccount }}
{{- if .create -}}
apiVersion: v1
kind: ServiceAccount
metadata:
  name: {{ include (printf "%s.serviceAccountName" $prefix) $ctx }}
  labels:
    {{- include (printf "%s.labels" $prefix) $ctx | nindent 4 }}
  {{- with .annotations }}
  annotations:
    {{- toYaml . | nindent 4 }}
  {{- end }}
{{- if not (kindIs "invalid" .automount) }}
automountServiceAccountToken: {{ .automount }}
{{- end }}
{{- end }}
{{- end }}
{{- end -}}
