# Branch DP2: risk process.
# Child FRs and DPs inside dp.risk_process.
# Only the cells below are stated. The other cells of this sibling set are unknown.

fr "asset_inventory" {
  alias = "FR2.1"
  parent = dp.risk_process
  statement = "Keep an inventory of information and other associated assets, with an owner for each asset."
  origin = "proposed"
  cites = [source.iso_27001, source.cis_controls]
  criterion "owned_inventory" {
    statement = "The inventory lists the information and other associated assets, and each asset has an owner (Annex A 5.9)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "risk_assessment" {
  alias = "FR2.2"
  parent = dp.risk_process
  statement = "Identify, analyze, and evaluate information security risks with repeatable results."
  origin = "proposed"
  cites = source.iso_27001
  criterion "repeatable" {
    statement = "Repeated risk assessments give consistent, valid, and comparable results (clause 6.1.2 b)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "risk_treatment" {
  alias = "FR2.3"
  parent = dp.risk_process
  statement = "Select a treatment and the necessary controls for each risk above the acceptance criteria."
  origin = "proposed"
  cites = source.iso_27001
  criterion "statement_of_applicability" {
    statement = "The Statement of Applicability lists the necessary controls, the reason to include each, whether each is implemented, and the reason to exclude any Annex A control (clause 6.1.3 d)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "supplier_risk" {
  alias = "FR2.4"
  parent = dp.risk_process
  statement = "Manage the information security risks of suppliers, including cloud services."
  origin = "proposed"
  cites = [source.iso_27001, source.nis2]
  criterion "supplier_agreements" {
    statement = "Supplier agreements state the security requirements, and the organization monitors and reviews supplier service delivery (Annex A 5.19 to 5.23)."
    origin = "source"
    cites = source.iso_27001
  }
}

dp "asset_register" {
  alias = "DP2.1"
  controls = [fr.asset_inventory]
  responsibility = "An asset register for information, systems, devices, and cloud services, updated from automatic discovery and from change records."
  decision = "selected"
  origin = "proposed"
}

dp "risk_method" {
  alias = "DP2.2"
  controls = [fr.risk_assessment]
  responsibility = "A documented risk method with likelihood and impact scales, risk acceptance criteria, and a risk register."
  decision = "selected"
  origin = "proposed"
}

dp "treatment_plan" {
  alias = "DP2.3"
  controls = [fr.risk_treatment]
  responsibility = "A risk treatment plan and a Statement of Applicability, approved by the risk owners."
  decision = "selected"
  origin = "proposed"
}

dp "supplier_program" {
  alias = "DP2.4"
  controls = [fr.supplier_risk]
  responsibility = "A security assessment before each new supplier, security clauses in contracts, and a periodic review of each critical supplier."
  decision = "selected"
  origin = "proposed"
}

influence {
  from = [dp.asset_register]
  to = fr.asset_inventory
  effect = "material"
  mechanism = "The register is the inventory, and its update sources decide whether it is complete."
  mechanism_source = "inferred"
}

influence {
  from = [dp.risk_method]
  to = fr.risk_assessment
  effect = "material"
  mechanism = "Fixed scales and criteria make two assessments of the same risk give the same result."
  mechanism_source = "inferred"
}

influence {
  from = [dp.treatment_plan]
  to = fr.risk_treatment
  effect = "material"
  mechanism = "The plan records the treatment and the controls for each risk."
  mechanism_source = "inferred"
}

influence {
  from = [dp.supplier_program]
  to = fr.supplier_risk
  effect = "material"
  mechanism = "The assessment, the contract clauses, and the reviews are the actions that manage supplier risk."
  mechanism_source = "inferred"
}

influence {
  from = [dp.asset_register]
  to = fr.risk_assessment
  effect = "material"
  mechanism = "The risk assessment works on the assets in the inventory, so a missing asset is a missing risk."
  mechanism_source = "inferred"
}

influence {
  from = [dp.risk_method]
  to = fr.risk_treatment
  effect = "material"
  mechanism = "The risk ratings and the acceptance criteria decide which risks need a treatment."
  mechanism_source = "inferred"
}

influence {
  from = [dp.risk_method]
  to = fr.supplier_risk
  effect = "material"
  mechanism = "The same risk method rates the supplier risks, so it decides which suppliers are critical."
  mechanism_source = "inferred"
}
