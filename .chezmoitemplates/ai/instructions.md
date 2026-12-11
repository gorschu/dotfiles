{{- if .work -}}
{{ include ".chezmoitemplates/ai/work.md.asc" | decrypt }}
{{- else -}}
{{- $harnessSource := printf ".chezmoitemplates/ai/personal/%s.md.asc" .agent -}}
<!-- Managed by chezmoi.
Shared preferences: .chezmoitemplates/ai/personal.md.asc
Harness-specific preferences: {{ $harnessSource }}
-->

{{ include ".chezmoitemplates/ai/personal.md.asc" | decrypt | trim }}

{{ include $harnessSource | decrypt }}
{{- end -}}
