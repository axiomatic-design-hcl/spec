# Branch DP6: evaluation and improvement.
# Child FRs and DPs inside dp.evaluation_program.
# Only the cells below are stated. The other cells of this sibling set are unknown.

fr "security_objectives" {
  alias = "FR6.1"
  parent = dp.evaluation_program
  statement = "Set measurable security objectives, and monitor and measure the ISMS against them."
  origin = "proposed"
  cites = source.iso_27001
  criterion "measured" {
    statement = "The objectives are measurable where practicable, monitored, and updated, and the organization decides what to measure, how, and when (clauses 6.2 and 9.1)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "internal_audit" {
  alias = "FR6.2"
  parent = dp.evaluation_program
  need = [need.trust_evidence]
  statement = "Check at planned intervals that the ISMS conforms to the standard and to its own rules, and that it works."
  origin = "proposed"
  cites = source.iso_27001
  criterion "objective_audits" {
    statement = "Internal audits follow a program at planned intervals, the auditors are objective and impartial, and the results reach management (clause 9.2)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "management_review" {
  alias = "FR6.3"
  parent = dp.evaluation_program
  statement = "Have top management review the ISMS and decide the changes it needs."
  origin = "proposed"
  cites = source.iso_27001
  criterion "reviewed" {
    statement = "Top management reviews the ISMS at planned intervals with the required inputs, and records its decisions about improvement and changes (clause 9.3)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "corrective_action" {
  alias = "FR6.4"
  parent = dp.evaluation_program
  statement = "Remove the causes of nonconformities, and improve the ISMS continually."
  origin = "proposed"
  cites = source.iso_27001
  criterion "causes_removed" {
    statement = "Each nonconformity gets a corrective action, and the organization reviews whether the action worked (clauses 10.1 and 10.2)."
    origin = "source"
    cites = source.iso_27001
  }
}

dp "objectives_metrics" {
  alias = "DP6.1"
  controls = [fr.security_objectives]
  responsibility = "A set of security objectives, each with a metric, an owner, a target, and a measurement schedule."
  decision = "selected"
  origin = "proposed"
}

dp "audit_program" {
  alias = "DP6.2"
  controls = [fr.internal_audit]
  responsibility = "An internal audit program with a schedule, criteria, and a scope for each audit, and auditors who do not audit their own work."
  decision = "selected"
  origin = "proposed"
}

dp "review_meeting" {
  alias = "DP6.3"
  controls = [fr.management_review]
  responsibility = "A management review meeting at planned intervals, with the inputs that clause 9.3 lists and a record of the decisions."
  decision = "selected"
  origin = "proposed"
  cites = source.iso_27001
}

dp "corrective_process" {
  alias = "DP6.4"
  controls = [fr.corrective_action]
  responsibility = "A nonconformity log with root cause analysis, actions, owners, due dates, and an effectiveness check."
  decision = "selected"
  origin = "proposed"
}

influence {
  from = [dp.objectives_metrics]
  to = fr.security_objectives
  effect = "material"
  mechanism = "The metrics and the schedule decide what the organization measures and when."
  mechanism_source = "inferred"
}

influence {
  from = [dp.audit_program]
  to = fr.internal_audit
  effect = "material"
  mechanism = "The schedule, the scope, and the choice of auditors decide whether audits happen and whether they are impartial."
  mechanism_source = "inferred"
}

influence {
  from = [dp.review_meeting]
  to = fr.management_review
  effect = "material"
  mechanism = "The meeting is where top management reviews the inputs and records its decisions."
  mechanism_source = "inferred"
}

influence {
  from = [dp.corrective_process]
  to = fr.corrective_action
  effect = "material"
  mechanism = "The root cause analysis and the effectiveness check decide whether the cause is really removed."
  mechanism_source = "inferred"
}

influence {
  from = [dp.objectives_metrics]
  to = fr.management_review
  effect = "material"
  mechanism = "The results of monitoring and measurement are an input to the management review."
  mechanism_source = "inferred"
  source = "clause 9.3"
  cites = source.iso_27001
}

influence {
  from = [dp.audit_program]
  to = fr.management_review
  effect = "material"
  mechanism = "The audit results are an input to the management review."
  mechanism_source = "inferred"
  source = "clause 9.3"
  cites = source.iso_27001
}

influence {
  from = [dp.audit_program]
  to = fr.corrective_action
  effect = "material"
  mechanism = "The audit findings are nonconformities that the corrective action process must handle."
  mechanism_source = "inferred"
}
