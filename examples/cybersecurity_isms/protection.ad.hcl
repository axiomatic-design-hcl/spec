# Branch DP3: control set.
# Child FRs and DPs inside dp.control_set. They group the Annex A controls that
# most frameworks share. The CIS Controls and NIST CSF "Protect" cover the same areas.
# Only the cells below are stated. The other cells of this sibling set are unknown.

fr "access_control" {
  alias = "FR3.1"
  parent = dp.control_set
  statement = "Give each person and each service only the access that their role needs, and confirm their identity."
  origin = "proposed"
  cites = [source.iso_27001, source.cis_controls]
  criterion "least_privilege" {
    statement = "Access rights follow the access control policy, and the organization reviews them at planned intervals (Annex A 5.15, 5.18, and 8.2)."
    origin = "source"
    cites = source.iso_27001
  }
  criterion "card_data_mfa" {
    statement = "Multi-factor authentication protects all access into the cardholder data environment (PCI DSS requirement 8.4.2)."
    metric = "all access into the cardholder data environment uses multi-factor authentication"
    op = "=="
    value = true
    under = context.card_data
    origin = "source"
    cites = source.pci_dss
  }
}

fr "vulnerability_management" {
  alias = "FR3.2"
  parent = dp.control_set
  statement = "Find and fix technical vulnerabilities and insecure configurations before attackers use them."
  origin = "proposed"
  cites = [source.iso_27001, source.cis_controls]
  criterion "managed" {
    statement = "The organization gets information about technical vulnerabilities, rates its exposure, and takes action. Configurations follow documented baselines (Annex A 8.8 and 8.9)."
    origin = "source"
    cites = source.iso_27001
  }
  criterion "card_data_patch_time" {
    statement = "Critical or high-security patches are installed within one month of release (PCI DSS requirement 6.3.3)."
    metric = "time from release to installation of a critical or high-security patch"
    op = "<="
    value = 1
    unit = "month"
    under = context.card_data
    origin = "source"
    cites = source.pci_dss
  }
}

fr "data_protection" {
  alias = "FR3.3"
  parent = dp.control_set
  statement = "Keep information confidential and unchanged, at rest and in transit, according to its classification."
  origin = "proposed"
  cites = [source.iso_27001, source.gdpr]
  criterion "classified_and_encrypted" {
    statement = "Information is classified, and the cryptography rules for each class are applied (Annex A 5.12, 5.13, and 8.24)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "network_security" {
  alias = "FR3.4"
  parent = dp.control_set
  statement = "Limit network traffic to what the services need, and separate networks by trust level."
  origin = "proposed"
  cites = [source.iso_27001, source.cis_controls]
  criterion "segregated" {
    statement = "Networks are secured, managed, and separated into groups of services, users, and systems (Annex A 8.20 to 8.22)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "secure_development" {
  alias = "FR3.5"
  parent = dp.control_set
  statement = "Build and change software without adding security weaknesses."
  origin = "proposed"
  cites = [source.iso_27001, source.cis_controls]
  criterion "secure_lifecycle" {
    statement = "Secure development rules apply to each change, security testing is part of development, and changes follow change management (Annex A 8.25 to 8.29 and 8.32)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "malware_protection" {
  alias = "FR3.6"
  parent = dp.control_set
  statement = "Prevent, detect, and remove malware on endpoints and servers."
  origin = "proposed"
  cites = [source.iso_27001, source.cis_controls]
  criterion "protected" {
    statement = "Protection against malware is in place, and user awareness supports it (Annex A 8.7)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "people_security" {
  alias = "FR3.7"
  parent = dp.control_set
  statement = "Make sure that staff are suitable, aware, and trained for their security duties."
  origin = "proposed"
  cites = [source.iso_27001, source.cis_controls]
  criterion "competent_and_aware" {
    statement = "Staff are screened, competent, and aware of the policy and of their part in the ISMS (clauses 7.2 and 7.3, Annex A 6.1 to 6.8)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "physical_security" {
  alias = "FR3.8"
  parent = dp.control_set
  statement = "Prevent unauthorized physical access to offices, equipment, and storage media."
  origin = "proposed"
  cites = source.iso_27001
  criterion "secured_areas" {
    statement = "Physical perimeters and entry controls protect areas with information and equipment, and media are disposed of securely (Annex A 7.1 to 7.14)."
    origin = "source"
    cites = source.iso_27001
  }
}

dp "identity_access" {
  alias = "DP3.1"
  controls = [fr.access_control]
  responsibility = "A central identity provider with role-based access, multi-factor authentication, privileged access management, and periodic access reviews."
  decision = "selected"
  origin = "proposed"
}

dp "hardening_patching" {
  alias = "DP3.2"
  controls = [fr.vulnerability_management]
  responsibility = "Secure configuration baselines, regular vulnerability scans, and a patch process with a deadline for each severity."
  decision = "selected"
  origin = "proposed"
}

dp "classification_crypto" {
  alias = "DP3.3"
  controls = [fr.data_protection]
  responsibility = "An information classification scheme with labels, encryption at rest and in transit, and key management."
  decision = "selected"
  origin = "proposed"
}

dp "network_segmentation" {
  alias = "DP3.4"
  controls = [fr.network_security]
  responsibility = "Network segments by trust level, firewalls with default deny, and filtering of web access."
  decision = "selected"
  origin = "proposed"
}

dp "secure_sdlc" {
  alias = "DP3.5"
  controls = [fr.secure_development]
  responsibility = "Secure coding rules, code review, security tests in the build pipeline, separate development and production environments, and change approval."
  decision = "selected"
  origin = "proposed"
}

dp "endpoint_protection" {
  alias = "DP3.6"
  controls = [fr.malware_protection]
  responsibility = "Endpoint protection software on all managed devices and servers, with central management."
  decision = "selected"
  origin = "proposed"
}

dp "people_program" {
  alias = "DP3.7"
  controls = [fr.people_security]
  responsibility = "Background screening, security terms in employment contracts, awareness training, and a process for staff who leave or change roles."
  decision = "selected"
  origin = "proposed"
}

dp "physical_controls" {
  alias = "DP3.8"
  controls = [fr.physical_security]
  responsibility = "Secure areas with entry control, equipment protection, a clear desk rule, and secure disposal of media."
  decision = "selected"
  origin = "proposed"
}

influence {
  from = [dp.identity_access]
  to = fr.access_control
  effect = "material"
  mechanism = "The identity provider and the role rules decide who gets access and how the user proves their identity."
  mechanism_source = "inferred"
}

influence {
  from = [dp.hardening_patching]
  to = fr.vulnerability_management
  effect = "material"
  mechanism = "The scans find the vulnerabilities, and the patch deadlines decide how long each one stays open."
  mechanism_source = "inferred"
}

influence {
  from = [dp.classification_crypto]
  to = fr.data_protection
  effect = "material"
  mechanism = "The classification selects the protection, and encryption keeps the information unreadable and unchanged without the key."
  mechanism_source = "inferred"
}

influence {
  from = [dp.network_segmentation]
  to = fr.network_security
  effect = "material"
  mechanism = "The firewall rules and the segments decide which traffic can pass between systems."
  mechanism_source = "inferred"
}

influence {
  from = [dp.secure_sdlc]
  to = fr.secure_development
  effect = "material"
  mechanism = "Reviews and security tests stop weaknesses before a change reaches production."
  mechanism_source = "inferred"
}

influence {
  from = [dp.endpoint_protection]
  to = fr.malware_protection
  effect = "material"
  mechanism = "The endpoint software blocks, detects, and removes malware on each managed device."
  mechanism_source = "inferred"
}

influence {
  from = [dp.people_program]
  to = fr.people_security
  effect = "material"
  mechanism = "Screening and training decide who joins and what they know about their security duties."
  mechanism_source = "inferred"
}

influence {
  from = [dp.physical_controls]
  to = fr.physical_security
  effect = "material"
  mechanism = "The entry controls decide who can physically reach the equipment and the media."
  mechanism_source = "inferred"
}

influence {
  from = [dp.identity_access]
  to = fr.data_protection
  effect = "material"
  mechanism = "Access control decides who can read the decrypted information, so it changes the confidentiality outcome."
  mechanism_source = "inferred"
}

influence {
  from = [dp.secure_sdlc]
  to = fr.vulnerability_management
  effect = "material"
  mechanism = "Secure development decides how many new vulnerabilities reach production, which changes the work of the patch process."
  mechanism_source = "inferred"
}

influence {
  from = [dp.people_program]
  to = fr.malware_protection
  effect = "material"
  mechanism = "Awareness training changes how often staff open malicious files and links."
  mechanism_source = "inferred"
  source = "Annex A 8.7"
  cites = source.iso_27001
}
