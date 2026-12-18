{{- $shared := ".chezmoitemplates/ai/shared.md.asc" -}}
{{- $scope := ternary "work" "personal" .work -}}
{{- $profile := printf ".chezmoitemplates/ai/%s.md.asc" $scope -}}
{{- $harness := printf ".chezmoitemplates/ai/%s/%s.md.asc" $scope .agent -}}
<!-- Managed by chezmoi.
Shared preferences: {{ $shared }}
Profile preferences: {{ $profile }}
Harness-specific preferences: {{ $harness }}
-->

{{ include $profile | decrypt | trim }}

{{ include $shared | decrypt | trim }}

{{ include $harness | decrypt | trim }}
