{{ define "common.labels" }}
  labels:
    generator: helm
    deployed: {{ now | htmlDate }}
    chart-version: {{ .Chart.AppVersion }}
    app-version: {{ .Values.version }}
    app.kubernetes.io/managed-by: {{ .Release.Service | quote }}
    app.kubernetes.io/instance: {{ .Release.Name | quote }}
    app.kubernetes.io/version: {{ .Values.version }}
    helm.sh/chart: "{{ .Chart.Name }}-{{ .Values.version }}"
{{ end }}

{{ define "creds.minio" }}
- name: MINIO_HOST_INTERNAL
  valueFrom:
    secretKeyRef:
      name: {{.Values.minio_secret}}
      key: minio_host_internal
- name: MINIO_PORT_INTERNAL
  valueFrom:
    secretKeyRef:
      name: {{.Values.minio_secret}}
      key: minio_port_internal
- name: MINIO_INTERNAL_SECURE
  valueFrom:
    secretKeyRef:
      name: {{.Values.minio_secret}}
      key: minio_internal_secure
- name: MINIO_HOST_EXTERNAL
  valueFrom:
    secretKeyRef:
      name: {{.Values.minio_secret}}
      key: minio_host_external
- name: MINIO_EXTERNAL_SECURE
  valueFrom:
    secretKeyRef:
      name: {{.Values.minio_secret}}
      key: minio_external_secure
- name: MINIO_EXTERNAL_PORT
  valueFrom:
    secretKeyRef:
      name: {{.Values.minio_secret}}
      key: minio_external_port
- name: MINIO_ACCESS_KEY
  valueFrom:
    secretKeyRef:
      name: {{.Values.minio_secret}}
      key: root-user
- name: MINIO_SECRET_KEY
  valueFrom:
    secretKeyRef:
      name: {{.Values.minio_secret}}
      key: root-password
{{ end }}

{{ define "creds.mongodb"}}
- name: MONGODB_USER
  valueFrom:
    secretKeyRef:
      name: {{.Values.mongodb_secret}}
      key: mongodb_user
- name: MONGODB_HOST
  valueFrom:
    secretKeyRef:
      name: {{.Values.mongodb_secret}}
      key: mongodb_host
- name: MONGODB_PORT
  valueFrom:
    secretKeyRef:
      name: {{.Values.mongodb_secret}}
      key: mongodb_port
- name: MONGODB_NAME
  valueFrom:
    secretKeyRef:
      name: {{.Values.mongodb_secret}}
      key: mongodb_name
- name: MONGODB_PASSWORD
  valueFrom:
    secretKeyRef:
      name: {{.Values.mongodb_secret}}
      key: mongodb-password
{{ end }}

{{ define "creds.postgresql"}}
- name: POSTGRES_USER
  valueFrom:
    secretKeyRef:
      name: {{.Values.postgres_secret}}
      key: postgres_user
- name: POSTGRES_HOST
  valueFrom:
    secretKeyRef:
      name: {{.Values.postgres_secret}}
      key: postgres_host
- name: POSTGRES_PORT
  valueFrom:
    secretKeyRef:
      name: {{.Values.postgres_secret}}
      key: postgres_port
- name: POSTGRES_DB
  valueFrom:
   secretKeyRef:
    name: {{.Values.postgres_secret}}
    key: postgres_db
- name: POSTGRES_PASSWORD
  valueFrom:
    secretKeyRef:
      name: {{.Values.postgres_secret}}  
      key: password
{{ end }}

{{ define "creds.redis"}}
- name: REDIS_PORT
  valueFrom:
    secretKeyRef:
      name: {{.Values.redis_secret}} 
      key: redis_port
- name: REDIS_HOST
  valueFrom:
    secretKeyRef:
      name: {{.Values.redis_secret}} 
      key: redis_host 
{{ end }}

{{ define "creds.rabbitmq"}}
- name: RABBITMQ_HOST
  valueFrom:
    secretKeyRef:
      name: {{.Values.rabbitmq_secret}} 
      key: rabbitmq_host
- name: RABBITMQ_PORT
  valueFrom:
    secretKeyRef:
      name: {{.Values.rabbitmq_secret}} 
      key: rabbitmq_port
- name: RABBITMQ_DEFAULT_USER
  valueFrom:
    secretKeyRef:
      name: {{.Values.rabbitmq_secret}} 
      key: rabbitmq_default_user
- name: RABBITMQ_DEFAULT_PASS
  valueFrom:
    secretKeyRef:
      name: {{.Values.rabbitmq_secret}} 
      key: rabbitmq_default_pass
- name: RABBITMQ_USER
  valueFrom:
    secretKeyRef:
      name: {{.Values.rabbitmq_secret}} 
      key: rabbitmq_user
- name: RABBITMQ_PASSWORD
  valueFrom:
    secretKeyRef:
      name: {{.Values.rabbitmq_secret}} 
      key: rabbitmq-password
{{ end }}

{{ define "creds.flower"}}
- name: FLOWER_USER
  valueFrom:
    secretKeyRef:
      name: {{.Values.flower_secret}} 
      key: FLOWER_USER
- name: FLOWER_PASSWORD
  valueFrom:
    secretKeyRef:
      name: {{.Values.flower_secret}} 
      key: FLOWER_PASSWORD
{{ end }}

{{ define "creds.automation"}}
- name: USER_ID
  valueFrom:
    secretKeyRef:
      name: {{.Values.automation_secret}} 
      key: USER_ID
- name: PASSWORD
  valueFrom:
    secretKeyRef:
      name: {{.Values.automation_secret}} 
      key: PASSWORD
- name: USER_NAME
  valueFrom:
    secretKeyRef:
      name: {{.Values.automation_secret}} 
      key: USER_NAME
- name: APP_SPECIFIC_PASSWORD
  valueFrom:
    secretKeyRef:
      name: {{.Values.automation_secret}} 
      key: APP_SPECIFIC_PASSWORD
- name: SENDGRID_API_KEY
  valueFrom:
    secretKeyRef:
      name: {{.Values.automation_secret}} 
      key: SENDGRID_API_KEY
{{ end }}