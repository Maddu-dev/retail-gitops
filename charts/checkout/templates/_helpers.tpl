{{- define "checkout.name" -}}{{- .Chart.Name | trunc 63 | trimSuffix "-" }}{{- end }}
{{- define "checkout.fullname" -}}{{ .Release.Name }}-{{ include "checkout.name" . }}{{- end }}
{{- define "checkout.labels" -}}
app.kubernetes.io/name: {{ include "checkout.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version }}
{{- end }}
{{- define "checkout.selectorLabels" -}}
app.kubernetes.io/name: {{ include "checkout.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
{{- define "checkout.serviceAccountName" -}}{{ .Values.serviceAccount.name | default (include "checkout.fullname" .) }}{{- end }}
{{- define "checkout.dbSecretName" -}}{{ include "checkout.fullname" . }}-db{{- end }}