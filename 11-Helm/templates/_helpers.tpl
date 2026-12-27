{{- define "sample-app.name" -}}
sample-app
{{- end -}}

{{- define "sample-app.fullname" -}}
{{ include "sample-app.name" . }}
{{- end -}}

{{- define "sample-app.labels" -}}
app.kubernetes.io/name: {{ include "sample-app.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{- define "sample-app.selectorLabels" -}}
app: sample-app
{{- end -}}
