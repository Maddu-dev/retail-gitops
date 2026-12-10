{{- define "orders.name" -}}{{- .Chart.Name | trunc 63 | trimSuffix "-" }}{{- end }}
{{- define "orders.fullname" -}}{{ .Release.Name }}-{{ include "orders.name" . }}{{- end }}
{{- define "orders.labels" -}}
app.kubernetes.io/name: {{ include "orders.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version }}
{{- end }}
{{- define "orders.selectorLabels" -}}
app.kubernetes.io/name: {{ include "orders.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
{{- define "orders.serviceAccountName" -}}{{ .Values.serviceAccount.name | default (include "orders.fullname" .) }}{{- end }}
{{- define "orders.dbSecretName" -}}{{ include "orders.fullname" . }}-db{{- end }}