{{/*
Provide default pod security context

Usage: include "alfresco-common.default-pod-security-context" ""

*/}}
{{- define "alfresco-common.default-pod-security-context" }}
    runAsNonRoot: true
    runAsUser: 33099
    fsGroup: 1000
    fsGroupChangePolicy: OnRootMismatch
{{- end }}

{{- define "default-pod-security-context" }}
{{- template "alfresco-common.default-pod-security-context" . }}
{{- end }}

{{/*
Provide default container security context

Usage: include "alfresco-common.default-security-context" ""

*/}}
{{- define "alfresco-common.default-security-context" }}
    runAsNonRoot: true
    allowPrivilegeEscalation: false
    capabilities:
      drop:
        - ALL
{{- end }}

{{- define "default-security-context" }}
{{- template "alfresco-common.default-security-context" . }}
{{- end }}

{{/*
Provide pod security context

Usage: include "alfresco-common.component-pod-security-context" $.Values

Takes a values map. Applies .podSecurityContext when it is a map, defaults when
it is unset or null. An empty map ({}) is applied as is, which lets users opt
out of the defaults. Charts must therefore default it to null, not {}.

*/}}
{{- define "alfresco-common.component-pod-security-context" }}
  securityContext:
{{- if kindIs "map" .podSecurityContext }}
  {{- .podSecurityContext | toYaml | nindent 4 }}
{{- else }}
{{- include "alfresco-common.default-pod-security-context" . }}
{{- end }}
{{- end }}

{{- define "component-pod-security-context" }}
{{- template "alfresco-common.component-pod-security-context" . }}
{{- end }}

{{/*
Provide container security context

Usage: include "alfresco-common.component-security-context" $.Values

Takes a values map. Applies .securityContext when it is a map, defaults when
it is unset or null. An empty map ({}) is applied as is, which lets users opt
out of the defaults. Charts must therefore default it to null, not {}.

*/}}
{{- define "alfresco-common.component-security-context" }}
  securityContext:
{{- if kindIs "map" .securityContext }}
  {{- .securityContext | toYaml | nindent 4 }}
{{- else }}
{{- include "alfresco-common.default-security-context" . }}
{{- end }}
{{- end }}

{{- define "component-security-context" }}
{{- template "alfresco-common.component-security-context" . }}
{{- end }}
