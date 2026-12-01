# Branch DP5: continuity management.
# Child FRs and DPs inside dp.continuity_management.
# Only the cells below are stated. The other cells of this sibling set are unknown.
# The recovery time and recovery point values come from the business impact
# analysis of each organization. This model does not invent them.

fr "backup_restore" {
  alias = "FR5.1"
  parent = dp.continuity_management
  statement = "Keep backup copies from which lost or damaged information can be restored."
  origin = "proposed"
  cites = [source.iso_27001, source.cis_controls]
  criterion "tested_backups" {
    statement = "Backup copies of information, software, and systems are kept and tested regularly according to the agreed backup policy (Annex A 8.13)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "continuity_readiness" {
  alias = "FR5.2"
  parent = dp.continuity_management
  statement = "Restore the critical ICT services within their recovery time objectives during a disruption."
  origin = "proposed"
  cites = [source.iso_27001, source.nis2]
  criterion "ict_readiness" {
    statement = "ICT readiness is planned, implemented, maintained, and tested from the business continuity objectives (Annex A 5.30)."
    origin = "source"
    cites = source.iso_27001
  }
}

fr "redundancy" {
  alias = "FR5.3"
  parent = dp.continuity_management
  statement = "Keep enough redundant capacity to meet the availability requirements."
  origin = "proposed"
  cites = source.iso_27001
  criterion "sufficient_redundancy" {
    statement = "Information processing facilities have enough redundancy to meet the availability requirements (Annex A 8.14)."
    origin = "source"
    cites = source.iso_27001
  }
}

dp "backup_scheme" {
  alias = "DP5.1"
  controls = [fr.backup_restore]
  responsibility = "Automatic backups with one offline or immutable copy, and regular restore tests."
  decision = "selected"
  origin = "proposed"
  holds_if = [assumption.backups_on_controlled_storage]
}

dp "continuity_plans" {
  alias = "DP5.2"
  controls = [fr.continuity_readiness]
  responsibility = "A business impact analysis, a continuity plan for each critical service, and regular exercises."
  decision = "selected"
  origin = "proposed"
}

dp "redundant_capacity" {
  alias = "DP5.3"
  controls = [fr.redundancy]
  responsibility = "Redundant infrastructure in separate failure zones, with tested failover."
  decision = "selected"
  origin = "proposed"
}

influence {
  from = [dp.backup_scheme]
  to = fr.backup_restore
  effect = "material"
  mechanism = "The backup schedule and the restore tests decide which copies exist and whether they can be restored."
  mechanism_source = "inferred"
}

influence {
  from = [dp.continuity_plans]
  to = fr.continuity_readiness
  effect = "material"
  mechanism = "The plans and the exercises decide the steps and the order in which the team restores each service."
  mechanism_source = "inferred"
}

influence {
  from = [dp.redundant_capacity]
  to = fr.redundancy
  effect = "material"
  mechanism = "The amount and the location of spare capacity decide whether one failure can stop a service."
  mechanism_source = "inferred"
}

influence {
  from = [dp.backup_scheme]
  to = fr.continuity_readiness
  effect = "material"
  mechanism = "The time to restore from backup is part of the time needed to bring a service back."
  mechanism_source = "inferred"
}

influence {
  from = [dp.redundant_capacity]
  to = fr.continuity_readiness
  effect = "material"
  mechanism = "Failover to redundant capacity can bring a service back without a restore."
  mechanism_source = "inferred"
}
