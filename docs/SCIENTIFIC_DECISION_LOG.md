# Scientific Decision Log

**Purpose:** Record dataset and methodology decisions with rationale (issue #028).  
**Rule:** Statistical methods must not be approved without technical review from the scientific analysis owner (Member 3). Member 1 coordinates but does not approve statistical methods alone.

## Decision log

| Date | Decision | Rationale | Alternatives considered | Owner/Reviewers | Status |
|---|---|---|---|---|---|
| 2026-11-14 | MVP investigation: INV-001 Precipitation trends (Kenya) | Clear challenge fit, NASA GPM IMERG availability, tractable MVP scope | Temperature/soil moisture/vegetation as MVP | Member 1, team | Accepted |
| 2026-11-14 | Primary dataset: NASA GPM IMERG (monthly, V07 target) | Global gridded precipitation, ~0.1° resolution, monthly product suitable for trend analysis | CHIRPS, TRMM, ERA5 precipitation | Members 2,3,1 | Draft/accepted pending final DOI/version confirmation |
| 2026-11-20 | Trend test: Mann-Kendall with Hamed-Rao autocorrelation correction | Non-parametric, robust for hydroclimate series; Hamed-Rao addresses autocorrelation | Original MK, Yue-Wang, prewhitening | Member 3 required | Implemented draft |
| 2026-11-20 | Magnitude: Theil-Sen slope with confidence interval | Robust median slope estimator, complements MK | OLS regression | Member 3 required | Implemented draft |
| 2026-11-20 | Multiple testing: Benjamini-Hochberg FDR | Controls expected false discovery proportion across grid cells | Bonferroni, no correction | Member 3 required | Implemented draft |
| 2026-11-20 | Classification semantics: no_significant_trend != stable | Avoids overclaiming; insufficient_data/inconclusive separated | "stable" label | Members 3,1,5 | Accepted |
| 2026-11-22 | Seasonal defaults for Kenya: MAM, JJAS, OND, JF | Reflects bimodal rainfall regime (long/short rains) and remaining seasons; configurable | DJF/MAM/JJA/SON, custom user seasons | Members 3,2 | Implemented draft |
| 2026-11-22 | No synthetic data presented as real NASA observations/results | Scientific integrity and challenge credibility | Synthetic demo mode | Team | Accepted |

## Scientific PR review checklist

Before merging any PR that changes scientific/statistical behavior:

- [ ] Method documented (name, assumptions, parameters, references).
- [ ] Input/output units and coordinate conventions documented.
- [ ] Missing/insufficient/inconclusive handling defined (no zero-imputation, no "stable" mislabel).
- [ ] Independent/reference comparison or validation evidence included where applicable.
- [ ] Determinism/provenance metadata preserved.
- [ ] Limitations and uncertainty surfaced.
- [ ] **Member 3 (scientific analysis owner) reviewed and approved.**
- [ ] Member 1 coordinated but did not approve statistical method alone.

## Change log

| Date | Change |
|---|---|
| 2026-11-29 | Initial decision log and scientific PR review checklist created. |
