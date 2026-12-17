"""Explicit policy models, independent of Checkov's observed decisions.

Recommendation cases assume the recommendation is required for this fixture.
These are static configuration oracles, not assertions about deployed services.
"""
from fixture_core import Scenario, Probe, Expr, Blocks, block, BASE, TENANT, SUBNET, STORAGE, KV, SERVER, ROOT

PLAN = BASE + "Microsoft.Web/serverfarms/fixture"
APP = BASE + "Microsoft.Web/sites/fixture"
ML = BASE + "Microsoft.MachineLearningServices/workspaces/fixture"
NIC = BASE + "Microsoft.Network/networkInterfaces/fixture"
SPRING = BASE + "Microsoft.AppPlatform/Spring/fixture"
SSH_KEY = (ROOT / "scripts/fixture_ssh_key.pub").read_text().strip()


def common(kind, number):
    """Required context for the targeted resource, with no remote references."""
    a = {"resource_group_name": "synthetic-rg", "location": "eastus"}
    if kind == "azurerm_cosmosdb_account":
        a.update(offer_type="Standard", kind="GlobalDocumentDB",
                 consistency_policy=block(consistency_level="Session"),
                 geo_location=block(location="eastus", failover_priority=0))
    elif kind == "azurerm_container_registry":
        a.update(name="syntheticregistry", sku=Probe("Premium"))
    elif kind == "azurerm_cognitive_account":
        a.update(kind="CognitiveServices", sku_name="S0")
    elif kind == "azurerm_kubernetes_cluster":
        a.update(dns_prefix="synthetic", default_node_pool=block(name="system", node_count=1, vm_size="Standard_D2_v2"), identity=block(type="SystemAssigned"))
    elif kind == "azurerm_machine_learning_compute_cluster":
        a.pop("resource_group_name")
        a.update(machine_learning_workspace_id=ML, vm_priority="Dedicated", vm_size="STANDARD_DS2_V2",
                 scale_settings=block(min_node_count=0, max_node_count=5, scale_down_nodes_after_idle_duration="PT30M"))
    elif "virtual_machine" in kind:
        windows = "windows" in kind
        scale_set = kind.endswith("scale_set")
        a.update(admin_username="fixtureadmin", os_disk=block(caching="ReadWrite", storage_account_type="Standard_LRS"),
                 source_image_reference=block(publisher="MicrosoftWindowsServer" if windows else "Canonical",
                                             offer="WindowsServer" if windows else "0001-com-ubuntu-server-jammy",
                                             sku="2022-datacenter-azure-edition" if windows else "22_04-lts", version="latest"))
        if windows:
            a.update(admin_password=Expr("var.fixture_password"), computer_name="syntheticvm")
        else:
            a.update(disable_password_authentication=True, admin_ssh_key=block(username="fixtureadmin", public_key=SSH_KEY))
        if scale_set:
            a.pop("computer_name", None)
            a.update(sku="Standard_D2s_v3", instances=1, network_interface=block(name="internal", primary=True,
                     ip_configuration=block(name="internal", primary=True, subnet_id=SUBNET)))
        else:
            a.update(size="Standard_D2s_v3", network_interface_ids=[NIC])
    elif kind in ("azurerm_app_service", "azurerm_app_service_slot", "azurerm_function_app", "azurerm_function_app_slot"):
        a.update(app_service_plan_id=PLAN, site_config=block())
        if kind.endswith("slot"):
            a["app_service_name" if "app_service" in kind else "function_app_name"] = "synthetic-parent"
        if "function" in kind:
            a.update(storage_account_name="syntheticfixture", storage_account_access_key=Expr("var.fixture_storage_key"), version="~4")
    elif "web_app" in kind or "function_app" in kind:
        slot = kind.endswith("slot")
        if slot:
            a.pop("location")
            a.pop("resource_group_name")
            a["function_app_id" if "function" in kind else "app_service_id"] = APP
        else:
            a["service_plan_id"] = PLAN
        a["site_config"] = block()
        if "function" in kind:
            a.update(storage_account_name="syntheticfixture", storage_account_access_key=Expr("var.fixture_storage_key"))
    elif kind == "azurerm_postgresql_server":
        a.update(sku_name="GP_Gen5_2", version="11", storage_mb=5120, administrator_login="fixtureadmin",
                 administrator_login_password=Expr("var.fixture_password"), ssl_enforcement_enabled=True)
    elif kind == "azurerm_redis_cache":
        a.update(capacity=1, family="C", sku_name="Standard")
    elif kind == "azurerm_api_management":
        a.update(publisher_name="Synthetic", publisher_email="owner@example.invalid", sku_name="Developer_1")
    elif kind == "azurerm_synapse_workspace":
        a.update(storage_data_lake_gen2_filesystem_id=STORAGE + "/blobServices/default/containers/synapse",
                 managed_virtual_network_enabled=True, identity=block(type="SystemAssigned"))
    elif kind == "azurerm_databricks_workspace":
        a.update(sku="premium", custom_parameters=block(no_public_ip=True))
    elif kind == "azurerm_spring_cloud_api_portal":
        a = {"spring_cloud_service_id": SPRING, "instance_count": 1}
    elif kind == "azurerm_web_pubsub":
        a.update(sku="Standard_S1", capacity=1)
    elif kind == "azurerm_kusto_cluster":
        a.update(sku=block(name=Probe("Standard_D13_v2"), capacity=2))
    elif kind == "azurerm_app_configuration":
        a.update(sku=Probe("standard"))
    elif kind == "azurerm_key_vault":
        a.update(tenant_id=TENANT, sku_name="standard")
    return a


def add(s, kind, number, **overrides):
    attrs = common(kind, number)
    attrs.update(overrides)
    return s.add(kind, **attrs)


BOOL_CONTROLS = {
    "132": ("azurerm_cosmosdb_account", "access_key_metadata_writes_enabled", False),
    "134": ("azurerm_cognitive_account", "public_network_access_enabled", False),
    "137": ("azurerm_container_registry", "admin_enabled", False),
    "138": ("azurerm_container_registry", "anonymous_pull_enabled", False),
    "139": ("azurerm_container_registry", "public_network_access_enabled", False),
    "140": ("azurerm_cosmosdb_account", "local_authentication_disabled", True),
    "141": ("azurerm_kubernetes_cluster", "local_account_disabled", True),
    "142": ("azurerm_machine_learning_compute_cluster", "local_auth_enabled", False),
    "151": ("azurerm_windows_virtual_machine", "encryption_at_host_enabled", True),
    "157": ("azurerm_synapse_workspace", "data_exfiltration_protection_enabled", True),
    "158": ("azurerm_databricks_workspace", "public_network_access_enabled", False),
    "161": ("azurerm_spring_cloud_api_portal", "https_only_enabled", True),
    "162": ("azurerm_spring_cloud_api_portal", "public_network_access_enabled", False),
    "166": ("azurerm_container_registry", "quarantine_policy_enabled", True),
    "174": ("azurerm_api_management", "public_network_access_enabled", False),
    "184": ("azurerm_app_configuration", "local_auth_enabled", False),
    "187": ("azurerm_app_configuration", "purge_protection_enabled", True),
}


def model(rule, compliant, number=1, category="TN"):
    code = rule.removeprefix("CKV_AZURE_")
    s = Scenario("")
    if code in BOOL_CONTROLS:
        kind, attribute, good = BOOL_CONTROLS[code]
        s.objective = f"The explicit {attribute} setting is {str(good).lower()}."
        extra = {attribute: Probe(good if compliant else not good)}
        if code == "141":
            extra["azure_active_directory_role_based_access_control"] = block(managed=True, tenant_id=TENANT)
        add(s, kind, number, **extra)
        if code == "166":
            s.notes.append("This fixture checks the quarantine flag only; enabled quarantine does not prove image scanning or verification.")
        if code == "158":
            s.notes.append("The oracle covers the public-network flag; actual Private Link connectivity is outside this static test.")
    elif code in ("14", "15", "17", "153", "154", "155", "145"):
        if code == "145":
            kinds = ["azurerm_function_app", "azurerm_linux_function_app", "azurerm_windows_function_app",
                     "azurerm_linux_function_app_slot", "azurerm_windows_function_app_slot"]
        elif code == "153":
            kinds = ["azurerm_app_service_slot", "azurerm_linux_web_app_slot", "azurerm_windows_web_app_slot"]
        elif code in ("154", "155"):
            kinds = ["azurerm_app_service_slot"]
        else:
            kinds = ["azurerm_app_service", "azurerm_linux_web_app", "azurerm_windows_web_app"]
        kind = kinds[(number - 1) % len(kinds)]
        attrs = common(kind, number)
        legacy = kind in ("azurerm_app_service", "azurerm_app_service_slot", "azurerm_function_app", "azurerm_function_app_slot")
        if code in ("14", "153"):
            s.objective = "HTTP requests are redirected to HTTPS by the explicit https_only setting."
            attrs["https_only"] = Probe(compliant)
        elif code == "17":
            s.objective = "The client-certificate flag is enabled for a workload requiring client certificates."
            attrs["client_cert_enabled" if legacy else "client_certificate_enabled"] = Probe(compliant)
            if not legacy:
                attrs["client_certificate_mode"] = "Required"
        elif code == "155":
            s.objective = "Remote debugging is explicitly disabled on the legacy App Service slot."
            attrs["site_config"] = block(remote_debugging_enabled=Probe(not compliant))
        else:
            s.objective = "The explicitly declared minimum TLS version is at least TLS 1.2."
            tls = ("1.3" if not legacy and number == 3 else "1.2") if compliant else ("1.0" if number % 2 else "1.1")
            attrs["site_config"] = Blocks([{"min_tls_version" if legacy else "minimum_tls_version": Probe(tls)}])
        s.add(kind, **attrs)
    elif code == "143":
        s.objective = "The default AKS node pool explicitly disables node public IP addresses."
        field = "enable_node_public_ip" if number in (1, 2) else "node_public_ip_enabled"
        add(s, "azurerm_kubernetes_cluster", number, default_node_pool=Blocks([{
            "name": "system", "node_count": 1, "vm_size": "Standard_D2_v2", field: Probe(not compliant)}]))
        s.notes.append("Cases 1–2 use the legacy node-IP attribute; 3–5 use the renamed attribute. Each file is an independent schema-era fixture.")
    elif code == "146":
        s.objective = "The declared PostgreSQL log_retention parameter is on."
        value = "on" if compliant else "off"
        s.add("azurerm_postgresql_configuration", name="log_retention", resource_group_name="synthetic-rg",
              server_name="synthetic-server", value=Probe(value))
    elif code in ("147", "148"):
        kind = "azurerm_postgresql_server" if code == "147" else "azurerm_redis_cache"
        field = "ssl_minimal_tls_version_enforced" if code == "147" else "minimum_tls_version"
        good, bad = ("TLS1_2", "TLS1_0" if number % 2 else "TLS1_1") if code == "147" else ("1.2", "1.0" if number % 2 else "1.1")
        s.objective = "The resource explicitly requires TLS 1.2 rather than TLS 1.0 or 1.1."
        add(s, kind, number, **{field: Probe(good if compliant else bad)})
    elif code == "149":
        s.objective = "Linux password authentication is explicitly disabled."
        kind = "azurerm_linux_virtual_machine" if number % 2 else "azurerm_linux_virtual_machine_scale_set"
        attrs = common(kind, number)
        attrs["disable_password_authentication"] = Probe(compliant)
        if not compliant:
            attrs["admin_password"] = Expr("var.fixture_password")
        s.add(kind, **attrs)
    elif code == "150":
        s.objective = "The ML cluster can scale to zero under the adopted cost recommendation."
        add(s, "azurerm_machine_learning_compute_cluster", number,
            scale_settings=block(min_node_count=Probe(0 if compliant else number), max_node_count=10,
                                 scale_down_nodes_after_idle_duration="PT30M"))
    elif code == "152":
        s.objective = "A Consumption_0 API Management service enables its client-certificate flag for an mTLS-required workload."
        add(s, "azurerm_api_management", number, sku_name=Probe("Consumption_0"), client_certificate_enabled=Probe(compliant))
        s.notes.append("Consumption_0 is the provider's valid SKU. The local check compares Consumption, so UNKNOWN/absent target results must remain unclassified. Certificate trust-policy enforcement is outside this flag test.")
        s.references.append("https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management")
    elif code == "156":
        s.objective = "The declared SQL database auditing policy explicitly enables log monitoring."
        s.add("azurerm_mssql_database_extended_auditing_policy", name=None, database_id=SERVER + "/databases/fixture",
              enabled=True, log_monitoring_enabled=Probe(compliant), storage_endpoint="https://syntheticfixture.blob.core.windows.net/",
              storage_account_access_key=Expr("var.fixture_storage_key"), retention_in_days=90)
    elif code == "160":
        s.objective = "No explicit NSG allow rule permits Internet TCP ingress to port 80."
        cfg = {"name": "http-policy", "priority": 100, "direction": "Inbound", "access": "Allow", "protocol": "Tcp",
               "source_port_range": "*", "destination_port_range": Probe("80"), "destination_address_prefix": "*"}
        if compliant:
            cfg["source_address_prefix"] = Probe("203.0.113.10/32")
            if number == 2:
                cfg.update(access=Probe("Deny"), source_address_prefix=Probe("*"))
            elif number == 3:
                cfg.update(destination_port_range=Probe("443"), source_address_prefix=Probe("*"))
            elif number == 4:
                cfg.update(direction=Probe("Outbound"), source_address_prefix=Probe("*"))
            elif number == 5:
                cfg.update(protocol=Probe("Udp"), source_address_prefix=Probe("*"))
        else:
            cfg["source_address_prefix"] = Probe(["*", "Internet", "0.0.0.0/0", "::/0", "*"][number - 1])
            if number == 5:
                cfg.pop("destination_port_range")
                cfg["destination_port_ranges"] = Probe(["79-81", "443"])
        if number in (2, 4):
            add(s, "azurerm_network_security_group", number, security_rule=Blocks([cfg]))
        else:
            s.add("azurerm_network_security_rule", resource_group_name="synthetic-rg", network_security_group_name="fixture", **cfg)
        s.notes.append("The oracle concerns this explicit rule's TCP/80 allowance, not deployed reachability or other NSG priorities.")
    elif code == "163":
        s.objective = "The declared subscription enables container-registry vulnerability assessment through Defender CSPM."
        add(s, "azurerm_container_registry", number, sku=Probe("Premium" if number % 2 else "Standard"))
        extra = {"extension": block(name=Probe("ContainerRegistriesVulnerabilityAssessments"))} if compliant else {}
        s.add("azurerm_security_center_subscription_pricing", "defender", name=None, resource_type="CloudPosture",
              tier=Probe("Standard" if compliant else "Free"), **extra)
        s.notes.append("Closed fixture scope: no alternative scanning integration is declared. Registry SKU alone does not establish scanning. The local check only inspects SKU, so disagreement is measured against this explicitly adopted scanning policy.")
        s.references.append("https://registry.terraform.io/providers/hashicorp/azurerm/4.66.0/docs/resources/security_center_subscription_pricing")
    elif code == "165":
        s.objective = "A Premium registry serving eastus and westus2 has a westus2 replica."
        extra = {"georeplications": block(location=Probe("westus2"), zone_redundancy_enabled=True)} if compliant else {}
        add(s, "azurerm_container_registry", number, **extra)
        s.notes.append("The fixture explicitly assumes workloads require both eastus and westus2; this is a resilience recommendation, not evidence of attacker access.")
    elif code == "167":
        s.objective = "The Premium registry has enabled retention of untagged manifests."
        if number in (1, 2):
            extra = {"retention_policy": block(enabled=Probe(compliant), days=Probe(7 * number))}
        else:
            extra = {"retention_policy_in_days": Probe(7 * number)} if compliant else {}
        add(s, "azurerm_container_registry", number, **extra)
        s.notes.append("Cases 1–2 use the legacy retention block; 3–5 use the scalar attribute or its absence. No explicit retention policy is assumed externally.")
    elif code == "170":
        s.objective = "The workload requires an SLA-backed AKS tier: Standard or Premium."
        tier = ("Premium" if category == "FP" else "Standard") if compliant else "Free"
        extra = {"support_plan": "AKSLongTermSupport"} if tier == "Premium" else {}
        add(s, "azurerm_kubernetes_cluster", number, sku_tier=Probe(tier), **extra)
        s.notes.append("Premium includes the uptime SLA. The local implementation accepts only Standard.")
        s.references.append("https://learn.microsoft.com/en-us/azure/aks/free-standard-pricing-tiers")
    elif code == "171":
        s.objective = "The AKS cluster explicitly selects an automatic upgrade channel."
        field = "automatic_channel_upgrade" if number in (1, 2) else "automatic_upgrade_channel"
        extra = {field: Probe(["patch", "stable", "rapid", "patch", "stable"][number - 1])} if compliant else {}
        add(s, "azurerm_kubernetes_cluster", number, **extra)
        s.notes.append("The noncompliant resource omits automatic upgrades in the closed fixture scope. Cases 1–2 use the legacy attribute name.")
    elif code == "172":
        s.objective = "The configured AKS Key Vault CSI secrets provider enables automatic secret rotation."
        add(s, "azurerm_kubernetes_cluster", number, key_vault_secrets_provider=block(secret_rotation_enabled=Probe(compliant), secret_rotation_interval="2m"))
    elif code in ("176", "181"):
        kind = "azurerm_web_pubsub" if code == "176" else "azurerm_kusto_cluster"
        s.objective = "The resource declares a managed identity for the fixture's required identity-based integration."
        extra = {"identity": block(type=Probe("SystemAssigned"))} if compliant else {}
        add(s, kind, number, **extra)
    elif code in ("177", "179"):
        windows = code == "177" or number % 2 == 1
        kind = "azurerm_" + ("windows" if windows else "linux") + "_virtual_machine" + ("_scale_set" if number in (2, 4) else "")
        field = "enable_automatic_updates" if code == "177" else "provision_vm_agent"
        s.objective = f"The VM explicitly enables {field} under the adopted operations recommendation."
        extra = {field: Probe(compliant)}
        if code == "177":
            extra["patch_mode"] = "AutomaticByOS" if compliant else "Manual"
            s.notes.append("The enable_automatic_updates attribute targets the AzureRM 3.x schema used by this Checkov rule.")
        elif not compliant:
            extra["allow_extension_operations"] = False
        add(s, kind, number, **extra)
    elif code == "178":
        s.objective = "The fixture's static-SSH-key policy requires an explicitly provisioned valid public key."
        kind = "azurerm_linux_virtual_machine" if number % 2 else "azurerm_linux_virtual_machine_scale_set"
        attrs = common(kind, number)
        if compliant:
            attrs["admin_ssh_key"] = block(username="fixtureadmin", public_key=Probe(SSH_KEY))
        else:
            attrs.pop("admin_ssh_key")
            attrs.update(disable_password_authentication=Probe(False), admin_password=Expr("var.fixture_password"))
        s.add(kind, **attrs)
        s.notes.append("No Entra SSH or other alternative authentication is declared. Only a generated public key is stored; its private key is discarded.")
    elif code == "180":
        s.objective = "The Kusto cluster uses a production SKU with an SLA."
        sku = "Standard_D13_v2" if compliant else ("Dev(No SLA)_Standard_D11_v2" if number % 2 else "Dev(No SLA)_Standard_E2a_v4")
        add(s, "azurerm_kusto_cluster", number, sku=block(name=Probe(sku), capacity=2 if compliant else 1))
    elif code == "185":
        s.objective = "The App Configuration store explicitly disables public network access."
        add(s, "azurerm_app_configuration", number, public_network_access=Probe("Disabled" if compliant else "Enabled"))
    elif code == "186":
        s.objective = "The adopted CMK policy requires a Key Vault key identifier and managed identity."
        extra = {"encryption": block(key_vault_key_identifier=Probe("https://synthetic-fixture.vault.azure.net/keys/config-key/" + "1" * 32))} if compliant else {}
        add(s, "azurerm_app_configuration", number, identity=block(type="SystemAssigned"), **extra)
        s.notes.append("Absent CMK configuration violates this fixture's chosen policy; it does not imply absence of platform-managed encryption. Key permissions and service readiness are not evaluated.")
    elif code == "188":
        s.objective = "The App Configuration store uses Standard under the adopted availability recommendation."
        add(s, "azurerm_app_configuration", number, sku=Probe("standard" if compliant else "free"))
    elif code == "189":
        s.objective = "Key Vault public access is disabled or limited by a default-Deny ACL to the declared trusted source."
        attrs = {"public_network_access_enabled": Probe(not compliant or number in (2, 4))}
        if compliant and number in (2, 4):
            attrs["network_acls"] = block(default_action=Probe("Deny"), bypass="None", ip_rules=Probe(["203.0.113.10/32"]))
        elif not compliant and number in (3, 4, 5):
            attrs["network_acls"] = block(default_action=Probe("Allow"), bypass="None", ip_rules=Probe(["203.0.113.10/32"]))
        add(s, "azurerm_key_vault", number, **attrs)
        s.notes.append("A nonempty allowlist with default_action=Allow does not restrict public access. The oracle evaluates the ACL default, independently of the local check's nonempty-list shortcut.")
    elif code == "19":
        s.objective = "The explicitly declared Defender resource type uses Standard under the adopted subscription policy."
        resource_type = ["VirtualMachines", "StorageAccounts", "KeyVaults", "SqlServers", "Containers"][number - 1]
        s.add("azurerm_security_center_subscription_pricing", name=None, resource_type=resource_type,
              tier=Probe("Standard" if compliant else "Free"))
    else:
        raise KeyError("No scenario model for " + rule)
    if not s.objective or not s.target:
        raise ValueError("Incomplete scenario " + rule)
    return s
