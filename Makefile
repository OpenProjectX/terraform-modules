.PHONY: check
check:
	tofu fmt -recursive -check
	tofu -chdir=modules/context init -backend=false
	tofu -chdir=modules/context validate
	tofu -chdir=modules/context test
