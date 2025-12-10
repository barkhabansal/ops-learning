package policies

default allow := false

# list of allowed log levels
allowed_levels := {"INFO", "WARN", "ERROR"}

# deny if the level is not one of the allowed values
violation[msg] if {
  rc := input.resource_changes[_]
  rc.type == "log-provider_log"
  level := rc.change.after.level
  not level in allowed_levels
  msg := sprintf("Resource %v has invalid level: %v, allowed values are %v", [rc.address, level, allowed_levels])
}

# allow if no violation
allow := true if {
  count(violation) == 0
}
