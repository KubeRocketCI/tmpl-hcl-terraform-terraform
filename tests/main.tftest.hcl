run "defaults" {
  command = apply

  assert {
    condition     = startswith(output.example, "hello world ")
    error_message = "The example output must start with the default variable value."
  }

  assert {
    condition     = length(output.random) > 0
    error_message = "The random output must not be empty."
  }
}

run "custom_value" {
  command = apply

  variables {
    example = "custom"
  }

  assert {
    condition     = startswith(output.example, "custom ")
    error_message = "The example output must start with the custom variable value."
  }
}
