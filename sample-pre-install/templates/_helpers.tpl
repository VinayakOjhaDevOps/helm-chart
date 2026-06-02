{{ define "common.labels" }}
  labels:
    generator: helm
    deployed: {{ now | htmlDate }}
    chart-version: {{ .Chart.AppVersion }}
    app.kubernetes.io/managed-by: {{ .Release.Service | quote }}
    app.kubernetes.io/instance: {{ .Release.Name | quote }}
{{ end }}