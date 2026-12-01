# Cybersecurity management system: the common requirements of ISO/IEC 27001:2022,
# with links to NIST CSF 2.0, CIS Controls v8.1, NIS2, GDPR, and PCI DSS v4.0.1.
#
# This is a proposed design, not a source reconstruction. Statements paraphrase
# the sources. They are not verbatim, except the GDPR quote in incidents.ad.hcl.
# The clause numbers in the text point to ISO/IEC 27001:2022 unless a text names
# another source. "Annex A 5.15" means control 5.15 in Annex A.
#
# The files split the model by branch:
#   design.ad.hcl       root needs, root FRs and DPs, and the root matrix
#   governance.ad.hcl   children of DP1
#   risk.ad.hcl         children of DP2
#   protection.ad.hcl   children of DP3
#   incidents.ad.hcl    children of DP4
#   continuity.ad.hcl   children of DP5
#   improvement.ad.hcl  children of DP6
#
# Validate the directory:
#   adhcl validate examples/cybersecurity_isms

source "iso_27001" {
  title = "ISO/IEC 27001:2022 Information security, cybersecurity and privacy protection. Information security management systems. Requirements"
}

source "iso_27002" {
  title = "ISO/IEC 27002:2022 Information security, cybersecurity and privacy protection. Information security controls"
}

source "nist_csf" {
  title = "NIST Cybersecurity Framework (CSF) 2.0"
  doi = "10.6028/NIST.CSWP.29"
}

source "cis_controls" {
  title = "CIS Critical Security Controls v8.1"
}

source "nis2" {
  title = "Directive (EU) 2022/2555 (NIS2 Directive)"
  url = "https://eur-lex.europa.eu/eli/dir/2022/2555/oj"
}

source "gdpr" {
  title = "Regulation (EU) 2016/679 (General Data Protection Regulation)"
  url = "https://eur-lex.europa.eu/eli/reg/2016/679/oj"
}

source "pci_dss" {
  title = "Payment Card Industry Data Security Standard (PCI DSS) v4.0.1"
}

design "isms" {
  boundary = "The information security management system (ISMS) of one organization that builds and runs software services. It includes governance, risk management, security controls, incident handling, continuity, and improvement. It excludes the certification body and its audit, product features that are not about security, and the technical design inside each control."
  level = "management system"
}

stakeholder "top_management" {
  role = "The people who direct and control the organization at the highest level."
}

stakeholder "customers" {
  role = "Organizations and people who use the services and give their information to the organization."
}

stakeholder "regulators" {
  role = "Supervisory authorities, CSIRTs, and data protection authorities."
}

need "protect_information" {
  statement = "Keep the confidentiality, integrity, and availability of the information of the organization and its customers."
  stakeholder = stakeholder.customers
  origin = "inferred"
  cites = source.iso_27001
}

need "trust_evidence" {
  statement = "Show customers, auditors, and regulators that the organization manages its security risks."
  why = "Customers and contracts often ask for an ISO/IEC 27001 certificate or a similar report."
  stakeholder = stakeholder.customers
  origin = "inferred"
  cites = source.iso_27001
}

need "risk_decisions" {
  statement = "Know the security risks and decide which risks to treat and which to accept."
  stakeholder = stakeholder.top_management
  origin = "inferred"
  cites = [source.iso_27001, source.nist_csf]
}

need "keep_services_running" {
  statement = "Keep critical services running, or restore them fast, after an incident or another disruption."
  stakeholder = stakeholder.customers
  origin = "inferred"
  cites = [source.iso_27001, source.nist_csf]
}

need "meet_obligations" {
  statement = "Meet the legal, regulatory, and contractual security obligations."
  stakeholder = stakeholder.regulators
  origin = "inferred"
  cites = [source.iso_27001, source.nis2, source.gdpr]
}

constraint "mandatory_clauses" {
  statement = "Meet every requirement in clauses 4 to 10 of ISO/IEC 27001:2022. A certified ISMS cannot exclude any of them."
  kind = "certification"
  origin = "inferred"
  cites = source.iso_27001
}

constraint "annex_a_reference" {
  statement = "Compare the selected controls with the 93 controls of Annex A. The Statement of Applicability gives the reason to include each control and the reason to exclude any Annex A control."
  kind = "certification"
  origin = "inferred"
  cites = source.iso_27001
}

assumption "backups_on_controlled_storage" {
  statement = "Backup copies are kept only on storage that is in the asset inventory and inside the scope of the access and cryptography controls."
  status = "to_validate"
  origin = "proposed"
}

assumption "findings_start_new_cycle" {
  statement = "Findings from audits, reviews, and incidents change another part of the ISMS only through a new, approved decision in the next planned cycle. They do not change that part directly."
  status = "to_validate"
  origin = "proposed"
}

context "nis2_entity" {
  description = "The organization is an essential or important entity under the NIS2 Directive, as national law transposes it."
}

context "personal_data_controller" {
  description = "The organization is a controller of personal data under the GDPR."
}

context "card_data" {
  description = "The organization stores, processes, or transmits payment card data, so PCI DSS applies."
}

# Root functional requirements (FR1 to FR6). They follow the plan-do-check-act
# cycle of the standard and the six functions of NIST CSF 2.0.

fr "govern" {
  alias = "FR1"
  need = [need.meet_obligations, need.trust_evidence]
  statement = "Make top management accountable for information security, with an approved policy, assigned roles, and enough resources."
  bounded_by = [constraint.mandatory_clauses]
  origin = "proposed"
  cites = [source.iso_27001, source.nist_csf]
  criterion "leadership" {
    statement = "Top management shows leadership and commitment for the ISMS, and gives it the resources it needs (clauses 5.1 and 7.1)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "manage_risk" {
  alias = "FR2"
  need = [need.risk_decisions, need.protect_information]
  statement = "Decide a treatment for each information security risk according to the risk acceptance criteria."
  bounded_by = [constraint.annex_a_reference]
  origin = "proposed"
  cites = [source.iso_27001, source.nist_csf]
  criterion "planned_assessment" {
    statement = "Risk assessments run at planned intervals, and when significant changes are proposed or occur (clause 8.2)."
    origin = "source"
    cites = source.iso_27001
  }
  criterion "owner_approval" {
    statement = "Risk owners approve the risk treatment plan and accept the residual risks (clause 6.1.3 f)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "protect" {
  alias = "FR3"
  need = [need.protect_information]
  statement = "Prevent unauthorized access to information, and unauthorized change of information and systems."
  bounded_by = [constraint.annex_a_reference]
  origin = "proposed"
  cites = [source.iso_27001, source.nist_csf]
  criterion "controls_operate" {
    statement = "Each control that the Statement of Applicability includes is in place and operates as planned (clauses 6.1.3 and 8.1)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "detect_respond" {
  alias = "FR4"
  need = [need.protect_information, need.meet_obligations]
  statement = "Detect information security events, and contain, remove, and report incidents."
  origin = "proposed"
  cites = [source.iso_27001, source.nist_csf]
  criterion "procedure" {
    statement = "The organization responds to each information security incident with its documented procedures (Annex A 5.26)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "recover" {
  alias = "FR5"
  need = [need.keep_services_running]
  statement = "Restore information and services after a disruption, within the recovery times that the business needs."
  origin = "proposed"
  cites = [source.iso_27001, source.nist_csf]
  criterion "objectives_met" {
    statement = "Recovery meets the recovery objectives that the business continuity plans state (Annex A 5.29 and 5.30)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "improve" {
  alias = "FR6"
  need = [need.trust_evidence]
  statement = "Measure the ISMS against its objectives, find nonconformities, and correct them."
  origin = "proposed"
  cites = [source.iso_27001, source.nist_csf]
  criterion "evaluation" {
    statement = "Internal audits and management reviews occur at planned intervals (clauses 9.2 and 9.3)."
    origin = "source"
    cites = source.iso_27001
  }
  criterion "correction" {
    statement = "Each nonconformity gets an action that removes its cause, and the organization reviews whether the action worked (clause 10.2)."
    origin = "source"
    cites = source.iso_27001
  }
}

# Root design parameters (DP1 to DP6).

dp "security_governance" {
  alias = "DP1"
  controls = [fr.govern]
  responsibility = "An information security policy that top management approves, the assignment of security roles and authorities, and the allocation of resources (clauses 5.1 to 5.3 and 7.1, Annex A 5.1 to 5.4)."
  decision = "selected"
  origin = "proposed"
  cites = source.iso_27001
}

dp "risk_process" {
  alias = "DP2"
  controls = [fr.manage_risk]
  responsibility = "A documented risk assessment and treatment process with risk criteria, an asset inventory, a risk register, a risk treatment plan, and the Statement of Applicability (clauses 6.1.2, 6.1.3, 8.2, and 8.3)."
  decision = "selected"
  origin = "proposed"
  cites = source.iso_27001
}

dp "control_set" {
  alias = "DP3"
  controls = [fr.protect]
  responsibility = "The organizational, people, physical, and technological controls that the risk treatment plan selects (Annex A 5 to 8)."
  decision = "selected"
  origin = "proposed"
  cites = [source.iso_27001, source.iso_27002, source.cis_controls]
}

dp "incident_management" {
  alias = "DP4"
  controls = [fr.detect_respond]
  responsibility = "Logging, monitoring, and an incident response procedure with roles, severity levels, and reporting duties (Annex A 5.24 to 5.28, 8.15, and 8.16)."
  decision = "selected"
  origin = "proposed"
  cites = [source.iso_27001, source.nis2]
}

dp "continuity_management" {
  alias = "DP5"
  controls = [fr.recover]
  responsibility = "Backups, redundancy, and tested continuity plans for ICT services (Annex A 5.29, 5.30, 8.13, and 8.14)."
  decision = "selected"
  origin = "proposed"
  cites = source.iso_27001
}

dp "evaluation_program" {
  alias = "DP6"
  controls = [fr.improve]
  responsibility = "Security objectives with metrics, an internal audit program, management reviews, and a corrective action process (clauses 6.2, 9.1 to 9.3, and 10)."
  decision = "selected"
  origin = "proposed"
  cites = source.iso_27001
}

# Root matrix. FRs are rows and DPs are columns. All 36 cells are stated.
# Diagonal cells.

influence {
  from = [dp.security_governance]
  to = fr.govern
  effect = "material"
  mechanism = "The policy, the role assignments, and the resources are the means by which top management directs and owns information security."
  mechanism_source = "inferred"
  source = "clause 5"
  cites = source.iso_27001
}

influence {
  from = [dp.risk_process]
  to = fr.manage_risk
  effect = "material"
  mechanism = "The risk criteria and the assessment method decide how each risk is rated and which treatment it gets."
  mechanism_source = "inferred"
  source = "clauses 6.1.2 and 6.1.3"
  cites = source.iso_27001
}

influence {
  from = [dp.control_set]
  to = fr.protect
  effect = "material"
  mechanism = "The controls are what block unauthorized access and change."
  mechanism_source = "inferred"
}

influence {
  from = [dp.incident_management]
  to = fr.detect_respond
  effect = "material"
  mechanism = "Monitoring finds the events, and the response procedure decides how incidents are contained and reported."
  mechanism_source = "inferred"
}

influence {
  from = [dp.continuity_management]
  to = fr.recover
  effect = "material"
  mechanism = "Backups, redundancy, and continuity plans decide whether and how fast information and services come back."
  mechanism_source = "inferred"
}

influence {
  from = [dp.evaluation_program]
  to = fr.improve
  effect = "material"
  mechanism = "The metrics, audits, and reviews find nonconformities, and the corrective action process removes their causes."
  mechanism_source = "inferred"
}

# Below the diagonal: effects of an earlier DP on a later FR.

influence {
  from = [dp.security_governance]
  to = fr.manage_risk
  effect = "material"
  mechanism = "The roles that DP1 assigns name the risk owners. The risk owners approve the treatment plan and accept the residual risk."
  mechanism_source = "inferred"
  source = "clauses 5.3 and 6.1.3 f"
  cites = source.iso_27001
}

influence {
  from = [dp.security_governance]
  to = fr.protect
  effect = "material"
  mechanism = "The policy sets the rules that the controls enforce, and the resources limit which controls can operate."
  mechanism_source = "inferred"
}

influence {
  from = [dp.security_governance]
  to = fr.detect_respond
  effect = "material"
  mechanism = "The role assignments decide who can declare an incident and who reports it to the authorities."
  mechanism_source = "inferred"
}

influence {
  from = [dp.security_governance]
  to = fr.recover
  effect = "material"
  mechanism = "Top management decides the resources for recovery and who can start a continuity plan."
  mechanism_source = "inferred"
}

influence {
  from = [dp.security_governance]
  to = fr.improve
  effect = "material"
  mechanism = "Top management carries out the management review, so its roles and resources decide whether the review takes place."
  mechanism_source = "inferred"
  source = "clause 9.3"
  cites = source.iso_27001
}

influence {
  from = [dp.risk_process]
  to = fr.protect
  effect = "material"
  mechanism = "The risk treatment plan and the Statement of Applicability select which controls the organization implements."
  mechanism_source = "source"
  source = "clause 6.1.3 b to d"
  cites = source.iso_27001
}

influence {
  from = [dp.risk_process]
  to = fr.detect_respond
  effect = "material"
  mechanism = "The risk assessment decides which assets and events get priority for monitoring, and its impact ratings feed the incident severity levels."
  mechanism_source = "inferred"
}

influence {
  from = [dp.risk_process]
  to = fr.recover
  effect = "material"
  mechanism = "The risk assessment decides which services need continuity plans and in which order to restore them."
  mechanism_source = "inferred"
}

influence {
  from = [dp.risk_process]
  to = fr.improve
  effect = "material"
  mechanism = "The security objectives take into account the results of the risk assessment and the risk treatment, so the risk process changes what the ISMS measures."
  mechanism_source = "source"
  source = "clause 6.2"
  cites = source.iso_27001
}

influence {
  from = [dp.control_set]
  to = fr.detect_respond
  effect = "material"
  mechanism = "The controls decide which security events can occur and which signals exist for detection, for example the logs that each system writes."
  mechanism_source = "inferred"
}

influence {
  from = [dp.control_set]
  to = fr.recover
  effect = "material"
  mechanism = "The access and cryptography controls on systems and backups decide whether the recovery team can reach and read the backup copies in time."
  mechanism_source = "inferred"
}

influence {
  from = [dp.control_set]
  to = fr.improve
  effect = "material"
  mechanism = "The controls are the main subject of measurement and audit, so a change to them changes the results of the evaluation."
  mechanism_source = "inferred"
}

influence {
  from = [dp.incident_management]
  to = fr.recover
  effect = "material"
  mechanism = "Containment decisions, such as the isolation of a system, and the handover from response to recovery change when recovery can start."
  mechanism_source = "inferred"
}

influence {
  from = [dp.incident_management]
  to = fr.improve
  effect = "material"
  mechanism = "Incident records and monitoring results are inputs to the management review and to corrective action."
  mechanism_source = "inferred"
  source = "clause 9.3"
  cites = source.iso_27001
}

influence {
  from = [dp.continuity_management]
  to = fr.improve
  effect = "material"
  mechanism = "The results of continuity tests are inputs to the evaluation of the ISMS."
  mechanism_source = "inferred"
}

# Above the diagonal: each cell needs a reason for no effect.
# Many of these zeros hold only if findings act through the next planned cycle.

influence {
  from = [dp.risk_process]
  to = fr.govern
  effect = "none"
  origin = "inferred"
  because = "The risk process reports risks to top management. It does not change the policy, the roles, or the resources."
  holds_if = [assumption.findings_start_new_cycle]
}

influence {
  from = [dp.control_set]
  to = fr.govern
  effect = "none"
  origin = "inferred"
  because = "The controls carry out the policy. They do not set the policy or assign roles."
}

influence {
  from = [dp.incident_management]
  to = fr.govern
  effect = "none"
  origin = "inferred"
  because = "Incident handling uses the assigned roles. It does not change them."
  holds_if = [assumption.findings_start_new_cycle]
}

influence {
  from = [dp.continuity_management]
  to = fr.govern
  effect = "none"
  origin = "inferred"
  because = "The continuity plans do not change the policy, the roles, or the resources."
}

influence {
  from = [dp.evaluation_program]
  to = fr.govern
  effect = "none"
  origin = "inferred"
  because = "The audit and review program does not change who is accountable or what the policy says. Its findings can lead top management to a new decision about DP1."
  holds_if = [assumption.findings_start_new_cycle]
}

influence {
  from = [dp.control_set]
  to = fr.manage_risk
  effect = "none"
  origin = "inferred"
  because = "FR2 judges the treatment decision against the risk criteria. FR6 measures how well the controls work, and that result enters the next planned risk assessment."
  holds_if = [assumption.findings_start_new_cycle]
}

influence {
  from = [dp.incident_management]
  to = fr.manage_risk
  effect = "none"
  origin = "inferred"
  because = "Incident handling does not change the risk criteria or the treatment rules. Incident records reach the risk process only as input to its next planned run."
  holds_if = [assumption.findings_start_new_cycle]
}

influence {
  from = [dp.continuity_management]
  to = fr.manage_risk
  effect = "none"
  origin = "inferred"
  because = "The continuity plans do not change how risks are rated or which treatment a risk gets."
}

influence {
  from = [dp.evaluation_program]
  to = fr.manage_risk
  effect = "none"
  origin = "inferred"
  because = "The audit program checks the risk process. It does not change the risk criteria or the treatment rules."
  holds_if = [assumption.findings_start_new_cycle]
}

influence {
  from = [dp.incident_management]
  to = fr.protect
  effect = "none"
  origin = "inferred"
  because = "Containment actions, such as the lock of an account, use the existing access controls. They do not change the control rules or whether the controls operate as planned."
  holds_if = [assumption.findings_start_new_cycle]
}

influence {
  from = [dp.continuity_management]
  to = fr.protect
  effect = "none"
  origin = "inferred"
  because = "Backup copies live only on storage that the controls already cover, so a change to the backup plan does not open a new access path."
  holds_if = [assumption.backups_on_controlled_storage]
}

influence {
  from = [dp.evaluation_program]
  to = fr.protect
  effect = "none"
  origin = "inferred"
  because = "Audits and reviews observe the controls. They do not change the rules that the controls enforce."
  holds_if = [assumption.findings_start_new_cycle]
}

influence {
  from = [dp.continuity_management]
  to = fr.detect_respond
  effect = "none"
  origin = "inferred"
  because = "The continuity plans do not change how events are detected or how incidents are contained and reported."
}

influence {
  from = [dp.evaluation_program]
  to = fr.detect_respond
  effect = "none"
  origin = "inferred"
  because = "The audit program does not change the monitoring rules or the response procedure."
  holds_if = [assumption.findings_start_new_cycle]
}

influence {
  from = [dp.evaluation_program]
  to = fr.recover
  effect = "none"
  origin = "inferred"
  because = "The audit program does not change the backups, the redundancy, or the continuity plans."
  holds_if = [assumption.findings_start_new_cycle]
}

# The root matrix is lower triangular in this design order. The result is
# conditional on the two assumptions above.
expect "root_structure" {
  scope = design.isms
  classification = "decoupled"
  order = [
    dp.security_governance,
    dp.risk_process,
    dp.control_set,
    dp.incident_management,
    dp.continuity_management,
    dp.evaluation_program,
  ]
  basis = "conditional"
}
