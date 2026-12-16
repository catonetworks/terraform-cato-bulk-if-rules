# Changelog

## 0.2.0 (2026-12-16)

### Features
- Map `destination.group` on IFW rules (and rule exceptions / sub-policy scope), so advanced (app-category) groups can be referenced from Internet Firewall rules.

### Fixes
- Preserve the export's real "Default Section" `section_id` on import so it is adopted instead of recreated — the synthesized default-section placeholder no longer clobbers it.

## 0.1.1 (2026-12-15)

### Fixes
- Fixed move-rule section resolution: main-policy/sectionless rules now resolve
  to a synthesized default section instead of erroring "section not found". Each
  main-policy rule's section is resolved (`rules_in_sections.section_name` -> the
  rule's own `rule.section.name` -> a "Default Section" materialized only when
  some rule needs it), so `cato_bulk_if_move_rule` never receives an empty
  section name. Sub-policy scope rows are left untouched.

## 0.1.0 (2026-12-15)

### Breaking Changes
- BREAKING: renamed input `section_to_start_after_id` → `section_id_to_start_after` (provider argument unchanged).

## 0.0.15 (2026-12-13)

### Fixes
- Stop populating the deprecated `enabled` field in the `rule_data` passed to
  `cato_bulk_if_move_rule`. Rule enablement is managed by `cato_if_rule.rule.enabled`; the
  move-rule `enabled` is `Optional+Computed` and the provider writes the live value post-apply,
  so omitting it removes the "Attribute Deprecated: use cato_if_rule.rule.enabled" warning
  without changing enablement or rule ordering. `description` is still supplied.

## 0.0.13 (2026-12-07)

### Fixes
- Supply `enabled`/`description` in `rule_data` from the created `cato_if_rule`
  (try()-guarded so sub-policy scope rows fall back to null). Both are Optional+Computed
  in the move-rule schema and the provider writes the live API value post-apply, which
  otherwise produced a "was null, but now ..." inconsistent-result error on apply.

## 0.0.12 (2026-12-03)

### Changes
- Lower the required Terraform core version to `>= 1.5` (was `>= 1.13`) for broader compatibility.
- README: note potential incompatibility with older Terraform provider schemas (ENG-172967).


## 0.0.11 (2026-12-01)

### Changes
- Require the Cato provider `>= 2.0.1` (was `>= 0.0.5`).

## 0.0.10 (2026-11-24)

### Changes
- Require the Cato provider `>= 2.0.0` (now GA on the Terraform Registry).
- Forward primary rule destination `subnet` and `global_ip_range` to the corresponding provider fields.
- Fix `live_rule_count` null-safety: the provider returns `rules = null` for an empty live policy, so the dynamic empty-policy guard no longer errors on a greenfield tenant.
- README: replaced the early-access/beta provider notice with a GA notice.

## 0.0.9 (2026-11-16)

### Features
- Sub-policy support: `cato_if_sub_policy` with embedded API-created cleanup
  rule, `cato_if_rule.sub_rules` (keyed `<sub_policy_name>::<rule_name>`),
  scope rows ordered via `cato_bulk_if_move_rule`, shared `rule_bodies` local
  across main/sub/cleanup rules. New outputs: `sub_policy_ids`,
  `sub_policy_scope_rule_ids`, `sub_rule_ids`, `cleanup_rule_ids`,
  `unmanaged_sub_sections`, `unordered_sub_policies`,
  `unordered_sub_policy_rules`. Legacy (flat) JSON exports are unaffected.
- Added `allow_empty_policy` safety guard — planning fails when the policy
  JSON contains 0 rules unless explicitly allowed, protecting against
  truncated or wrong-tenant exports mass-destroying a live policy.
- README: brownfield import documentation now covers two options — native
  Terraform `import` blocks (recommended, declarative/previewable) and the
  `catocli import if_rules_to_tf` imperative alternative.

## 0.0.1 (2025-07-05)

### Features
- Initial bulk ifw rule module release

## 0.0.2 (2025-07-15)

### Features
- Refactor section data to sort and index by name to support reordering of source json without error

## 0.0.3 (2025-07-23)

### Features
- Fixed state management issues with name to id mapping

## 0.0.4 (2025-10-28)

### Features
- Fixed tracking.alert parsing and device_attributes

## 0.0.6 (2025-11-01)

### Features
- Updated required cato provider to 49 and TF version to >= 1.13

## 0.0.8 (2025-11-01)

### Features
- Updated import logic around customService with portrange, and subnet inpur params
