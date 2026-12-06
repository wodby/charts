{{/*
Return the proper frpc image name
*/}}
{{- define "frpc.image" -}}
{{ include "common.images.image" (dict "imageRoot" .Values.image "global" .Values.global) }}
{{- end -}}

{{/*
Create the name of the deployment
*/}}
{{- define "frpc.fullname" -}}
    {{ printf "%s" (include "common.names.fullname" .) }}
{{- end -}}

{{/*
Create the name of the service account to use
*/}}
{{- define "frpc.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
    {{ default (include "frpc.fullname" .) .Values.serviceAccount.name }}
{{- else -}}
    {{ default "default" .Values.serviceAccount.name }}
{{- end -}}
{{- end -}}

{{/*
Return the proper Docker Image Registry Secret Names
*/}}
{{- define "frpc.imagePullSecrets" -}}
{{- include "common.images.renderPullSecrets" (dict "images" (list .Values.image) "context" $) -}}
{{- end -}}

{{/*
Name the configuration configmap
*/}}
{{- define "frpc.configuration.configMap" -}}
{{- printf "%s-config" (include "common.names.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Name of the secret that stores frpc credentials
*/}}
{{- define "frpc.secretName" -}}
{{- if .Values.frpc.existingSecret -}}
{{- .Values.frpc.existingSecret -}}
{{- else -}}
{{- printf "%s-secret" (include "common.names.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}

{{/*
Whether the web terminal route is fully configured. Without Basic Auth the route
would put the Kubernetes API on the internet, so a partial configuration leaves
it off.
*/}}
{{- define "frpc.shellRouteEnabled" -}}
{{- if and .Values.frpc.shellLocation .Values.frpc.shellHttpUser (or .Values.frpc.shellHttpPassword .Values.frpc.existingSecret) -}}
true
{{- end -}}
{{- end -}}

{{/*
Name of the ConfigMap that stores the CA certificates FRPC trusts
*/}}
{{- define "frpc.tlsCAConfigMap" -}}
{{- printf "%s-tls-ca" (include "common.names.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Whether FRPC also trusts the system CAs. The value may arrive as a string.
*/}}
{{- define "frpc.tlsUseSystemCA" -}}
{{- if eq (toString .Values.frpc.tlsUseSystemCA) "true" -}}
true
{{- end -}}
{{- end -}}
