{{- define "catalog.name" -}}{{- .Chart.Name | trunc 63 | trimSuffix "-" }}{{- end }}
{{- define "catalog.fullname" -}}{{ .Release.Name }}-{{ include "catalog.name" . }}{{- end }}
{{- define "catalog.labels" -}}
app.kubernetes.io/name: {{ include "catalog.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version }}
{{- end }}
{{- define "catalog.selectorLabels" -}}
app.kubernetes.io/name: {{ include "catalog.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
{{- define "catalog.serviceAccountName" -}}{{ .Values.serviceAccount.name | default (include "catalog.fullname" .) }}{{- end }}
{{- define "catalog.dbSecretName" -}}{{ include "catalog.fullname" . }}-db{{- end }}