# Branch DP1: security governance.
# Child FRs and DPs inside dp.security_governance.
# Only the cells below are stated. The other cells of this sibling set are unknown.

fr "isms_scope" {
  alias = "FR1.1"
  parent = dp.security_governance
  statement = "Define the scope and the boundaries of the ISMS."
  origin = "proposed"
  cites = source.iso_27001
  criterion "documented_scope" {
    statement = "The scope is documented and states its boundaries, its interfaces, and its dependencies on other organizations (clause 4.3)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "obligations" {
  alias = "FR1.2"
  parent = dp.security_governance
  need = [need.meet_obligations]
  statement = "Identify the legal, regulatory, and contractual security requirements, and the needs of interested parties."
  origin = "proposed"
  cites = [source.iso_27001, source.nis2, source.gdpr]
  criterion "register" {
    statement = "A register lists the applicable requirements, including privacy and the protection of personal data (clause 4.2, Annex A 5.31 and 5.34)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "security_policy" {
  alias = "FR1.3"
  parent = dp.security_governance
  statement = "Keep an information security policy that top management approves and that staff know."
  origin = "proposed"
  cites = source.iso_27001
  criterion "approved_and_known" {
    statement = "Top management approves the policy, and the organization communicates it to staff and to relevant interested parties (clause 5.2, Annex A 5.1)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "roles" {
  alias = "FR1.4"
  parent = dp.security_governance
  statement = "Assign each security responsibility to a role, and separate conflicting duties."
  origin = "proposed"
  cites = source.iso_27001
  criterion "assigned" {
    statement = "Each ISMS responsibility has an assigned role with the authority it needs, and conflicting duties are separated (clause 5.3, Annex A 5.2 and 5.3)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "documented_information" {
  alias = "FR1.5"
  parent = dp.security_governance
  need = [need.trust_evidence]
  statement = "Keep the documented information that the standard and the ISMS need, under version and access control."
  origin = "proposed"
  cites = source.iso_27001
  criterion "controlled" {
    statement = "Documented information is available where it is needed, protected, and under change control (clause 7.5)."
    origin = "source"
    cites = source.iso_27001
  }
}

dp "scope_statement" {
  alias = "DP1.1"
  controls = [fr.isms_scope]
  responsibility = "A scope statement that names the services, locations, teams, and suppliers inside the ISMS, and the interfaces to everything outside it."
  decision = "selected"
  origin = "proposed"
}

dp "obligations_register" {
  alias = "DP1.2"
  controls = [fr.obligations]
  responsibility = "A register of laws, regulations, and contracts that apply, with an owner and a review date for each entry."
  decision = "selected"
  origin = "proposed"
}

dp "policy_set" {
  alias = "DP1.3"
  controls = [fr.security_policy]
  responsibility = "A top-level information security policy and topic-specific policies, for example access control and acceptable use, each with an owner and a review date."
  decision = "selected"
  origin = "proposed"
  cites = source.iso_27002
}

dp "role_matrix" {
  alias = "DP1.4"
  controls = [fr.roles]
  responsibility = "A responsibility matrix that names the ISMS owner, the risk owners, the asset owners, and the incident roles."
  decision = "selected"
  origin = "proposed"
}

dp "document_control" {
  alias = "DP1.5"
  controls = [fr.documented_information]
  responsibility = "A document control process with an owner, a version, an approval, and access rights for each controlled document."
  decision = "selected"
  origin = "proposed"
}

influence {
  from = [dp.scope_statement]
  to = fr.isms_scope
  effect = "material"
  mechanism = "The scope statement is the documented scope."
  mechanism_source = "inferred"
}

influence {
  from = [dp.obligations_register]
  to = fr.obligations
  effect = "material"
  mechanism = "The register is where the organization records each applicable requirement."
  mechanism_source = "inferred"
}

influence {
  from = [dp.policy_set]
  to = fr.security_policy
  effect = "material"
  mechanism = "The policy documents are the policy that top management approves and that staff read."
  mechanism_source = "inferred"
}

influence {
  from = [dp.role_matrix]
  to = fr.roles
  effect = "material"
  mechanism = "The matrix decides which role holds each responsibility and which duties are kept apart."
  mechanism_source = "inferred"
}

influence {
  from = [dp.document_control]
  to = fr.documented_information
  effect = "material"
  mechanism = "The control process decides who can read and change each document and which version is valid."
  mechanism_source = "inferred"
}

influence {
  from = [dp.scope_statement]
  to = fr.obligations
  effect = "material"
  mechanism = "The services and locations in the scope decide which laws and contracts apply."
  mechanism_source = "inferred"
}

influence {
  from = [dp.obligations_register]
  to = fr.security_policy
  effect = "material"
  mechanism = "The policy must address the applicable requirements, so a new obligation changes what the policy must say."
  mechanism_source = "inferred"
}
