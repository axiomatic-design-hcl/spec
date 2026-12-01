# Branch DP4: incident management.
# Child FRs and DPs inside dp.incident_management.
# Only the cells below are stated. The other cells of this sibling set are unknown.

fr "event_detection" {
  alias = "FR4.1"
  parent = dp.incident_management
  statement = "Record security events and detect abnormal behavior."
  origin = "proposed"
  cites = [source.iso_27001, source.nist_csf, source.cis_controls]
  criterion "logged_and_monitored" {
    statement = "Logs that record activities, exceptions, and faults are produced, stored, and protected, and networks and systems are monitored for abnormal behavior (Annex A 8.15 and 8.16)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "incident_response" {
  alias = "FR4.2"
  parent = dp.incident_management
  statement = "Assess each event, decide whether it is an incident, and contain the incident and remove its cause."
  origin = "proposed"
  cites = [source.iso_27001, source.nist_csf]
  criterion "assessed_and_handled" {
    statement = "Events are assessed and categorized, and incidents are handled with the documented procedures (Annex A 5.25 and 5.26)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "authority_notification" {
  alias = "FR4.3"
  parent = dp.incident_management
  need = [need.meet_obligations]
  statement = "Report incidents to the authorities within the legal deadlines."
  origin = "proposed"
  cites = [source.nis2, source.gdpr]
  criterion "nis2_early_warning" {
    statement = "Send an early warning to the CSIRT or the competent authority within 24 hours of becoming aware of a significant incident (NIS2 Article 23(4)(a))."
    metric = "time from awareness of a significant incident to the early warning"
    op = "<="
    value = 24
    unit = "hours"
    under = context.nis2_entity
    origin = "source"
    cites = source.nis2
  }
  criterion "nis2_notification" {
    statement = "Send an incident notification within 72 hours of becoming aware of a significant incident (NIS2 Article 23(4)(b))."
    metric = "time from awareness of a significant incident to the incident notification"
    op = "<="
    value = 72
    unit = "hours"
    under = context.nis2_entity
    origin = "source"
    cites = source.nis2
  }
  criterion "nis2_final_report" {
    statement = "Send a final report not later than one month after the incident notification (NIS2 Article 23(4)(d))."
    metric = "time from the incident notification to the final report"
    op = "<="
    value = 1
    unit = "month"
    under = context.nis2_entity
    origin = "source"
    cites = source.nis2
  }
  criterion "gdpr_breach_notification" {
    statement = "Quote from GDPR Article 33(1): the controller shall notify the supervisory authority \"without undue delay and, where feasible, not later than 72 hours after having become aware of it\"."
    metric = "time from awareness of a personal data breach to notification of the supervisory authority"
    op = "<="
    value = 72
    unit = "hours"
    under = context.personal_data_controller
    origin = "source"
    cites = source.gdpr
  }
}

fr "incident_learning" {
  alias = "FR4.4"
  parent = dp.incident_management
  statement = "Learn from incidents, and keep evidence about them."
  origin = "proposed"
  cites = source.iso_27001
  criterion "lessons_and_evidence" {
    statement = "Knowledge from incidents strengthens the controls, and evidence is identified, collected, and kept (Annex A 5.27 and 5.28)."
    origin = "source"
    cites = source.iso_27001
  }
}

dp "logging_monitoring" {
  alias = "DP4.1"
  controls = [fr.event_detection]
  responsibility = "Central log collection with protected logs, synchronized clocks, and alert rules (Annex A 8.15 to 8.17)."
  decision = "selected"
  origin = "proposed"
  cites = source.iso_27001
}

dp "response_procedure" {
  alias = "DP4.2"
  controls = [fr.incident_response]
  responsibility = "An incident response plan with roles, severity levels, playbooks for common incidents, and escalation paths."
  decision = "selected"
  origin = "proposed"
}

dp "notification_procedure" {
  alias = "DP4.3"
  controls = [fr.authority_notification]
  responsibility = "A notification procedure with a legal contact, report templates, the contact points of each authority, and a decision record for each reportable incident."
  decision = "selected"
  origin = "proposed"
}

dp "post_incident_review" {
  alias = "DP4.4"
  controls = [fr.incident_learning]
  responsibility = "A review after each significant incident, and rules for the collection and storage of evidence."
  decision = "selected"
  origin = "proposed"
}

influence {
  from = [dp.logging_monitoring]
  to = fr.event_detection
  effect = "material"
  mechanism = "The log sources and the alert rules decide which events are recorded and which are detected."
  mechanism_source = "inferred"
}

influence {
  from = [dp.response_procedure]
  to = fr.incident_response
  effect = "material"
  mechanism = "The plan and the playbooks decide how the team rates, contains, and removes each incident."
  mechanism_source = "inferred"
}

influence {
  from = [dp.notification_procedure]
  to = fr.authority_notification
  effect = "material"
  mechanism = "The procedure decides who sends which report to which authority, and how fast."
  mechanism_source = "inferred"
}

influence {
  from = [dp.post_incident_review]
  to = fr.incident_learning
  effect = "material"
  mechanism = "The review turns each incident into actions, and the evidence rules decide what is kept."
  mechanism_source = "inferred"
}

influence {
  from = [dp.logging_monitoring]
  to = fr.incident_response
  effect = "material"
  mechanism = "The alerts start the response, so the alert rules decide which incidents the team sees and when."
  mechanism_source = "inferred"
}

influence {
  from = [dp.response_procedure]
  to = fr.authority_notification
  effect = "material"
  mechanism = "The severity rating decides whether an incident is reportable, and the time of that decision starts the legal deadlines."
  mechanism_source = "inferred"
}

influence {
  from = [dp.response_procedure]
  to = fr.incident_learning
  effect = "material"
  mechanism = "The records that responders keep are the evidence and the input to the review."
  mechanism_source = "inferred"
}
