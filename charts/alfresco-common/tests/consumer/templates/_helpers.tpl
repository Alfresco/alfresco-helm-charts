{{/*
Chart level helpers expected by alfresco-common.serviceaccount, they mimic
what the application charts define in their own _helpers.tpl.
*/}}
{{- define "alfresco-common-consumer.fullname" -}}
{{- printf "%s-%s" .Release.Name .Chart.Name | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "alfresco-common-consumer.labels" -}}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version }}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "alfresco-common-consumer.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "alfresco-common-consumer.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}
