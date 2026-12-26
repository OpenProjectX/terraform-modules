variables {
  context = { application = "payments", component = "api", environment = "dev", owner = "payments", cost_center = "engineering", classification = "internal" }
}
run "valid" {
  command = plan
  assert {
    condition     = output.name == "opx-payments-dev-api" && output.tags.Environment == "dev" && length(output.tags) == 7
    error_message = "Unexpected naming or tag contract"
  }
}
run "reject_unknown_environment" {
  command = plan
  variables {
    context = { application = "payments", component = "api", environment = "production", owner = "payments", cost_center = "engineering", classification = "internal" }
  }
  expect_failures = [var.context]
}
run "truncate" {
  command = plan
  variables {
    context = { application = "long-application-name-that-requires-truncation", component = "background-job-execution", environment = "prod", owner = "payments", cost_center = "engineering", classification = "restricted" }
  }
  assert {
    condition     = length(output.name) == 63 && can(regex("-[0-9a-f]{12}$", output.name))
    error_message = "Long names require a stable digest suffix."
  }
}
