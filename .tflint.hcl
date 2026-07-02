plugin "azurerm" {
    enabled = true
    version = "0.26.0"
    source  = "github.com/terraform-linters/tflint-ruleset-azurerm"
}

rule "terraform_naming_convention" {
    enabled = true
}

rule "terraform_documented_variables" {
    enabled = false
}

rule "terraform_documented_outputs" {
    enabled = false
}

rule "terraform_typed_variables" {
    enabled = true
}

# Modules inherit required_version and required_providers from root
rule "terraform_required_version" {
    enabled = false
}

rule "terraform_required_providers" {
    enabled = false
}
