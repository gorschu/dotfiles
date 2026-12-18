{{- $shared := ".chezmoitemplates/ai/shared.md.asc" -}}
{{- $profile := ternary ".chezmoitemplates/ai/work.md.asc" ".chezmoitemplates/ai/personal.md.asc" .work -}}
{{- $harness := printf ".chezmoitemplates/ai/personal/%s.md.asc" .agent -}}
<!-- Managed by chezmoi.
Shared preferences: {{ $shared }}
Profile preferences: {{ $profile }}
{{ if not .work }}Harness-specific preferences: {{ $harness }}
{{ end }}-->

{{ include $profile | decrypt | trim }}

{{ include $shared | decrypt | trim }}{{ if not .work }}

{{ include $harness | decrypt | trim }}{{ end }}
