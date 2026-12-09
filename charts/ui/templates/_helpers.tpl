{{- define "ui.name" -}}{{- .Chart.Name | trunc 63 | trimSuffix "-" }}{{- end }}
{{- define "ui.fullname" -}}{{ .Release.Name }}-{{ include "ui.name" . }}{{- end }}
{{- define "ui.labels" -}}
app.kubernetes.io/name: {{ include "ui.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version }}
{{- end }}
{{- define "ui.selectorLabels" -}}
app.kubernetes.io/name: {{ include "ui.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
{{- define "ui.serviceAccountName" -}}{{ .Values.serviceAccount.name | default (include "ui.fullname" .) }}{{- end }}
{{- define "ui.dbSecretName" -}}{{ include "ui.fullname" . }}-db{{- end }}