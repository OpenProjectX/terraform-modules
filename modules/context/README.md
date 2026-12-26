# Context

Supply application, component, owner and cost_center as lowercase slugs. Environment is dev, uat or prod. Classification is public, internal, confidential or restricted. See tests/context.tftest.hcl for inputs.

Outputs are name (up to 63 characters) and seven tags. Long names include a digest of the full input. Check service-specific constraints and add an account-specific suffix for globally unique resources. Never put secrets in labels.
