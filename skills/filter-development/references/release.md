# Formal evidence, reproduction and release

## Verify the actual contracts

Inspect current code and docs before giving commands. Confirm environment, dataset path/version, scoring implementation, parameter names, output schema and artifact destinations.

Development evaluation and the production pipeline have different responsibilities even when they share scoring. Development compares against labels; production persists runtime decisions at scale. A development `score` column is not automatically the same persisted field as `filter_<name>_v1_score` in the production database.

If the guide requires formal-run-qualified score writeback, verify whether it actually occurs. A source score, predictions.json or pipeline output does not silently satisfy that requirement. Implement the missing behavior if within scope or explicitly record and resolve an accepted deviation. Do not invent extra min/max columns in the development dataset merely because runtime payloads contain them.

## Formal run and runtime agreement

- Record clean source commit, exact input dataset revision, model revision if any, preprocessing, selected rule and run settings. “dirty=false” means the code checkout was clean; it says nothing about dataset quality.
- Preserve frozen labels/membership and avoid accidental rescoring mutations. State whether an operation creates a new Lance version or a new dataset.
- If runtime agreement is required, choose a small representative sample with stable IDs, including decision boundaries and relevant image formats. Use the real pipeline's shadow/score-only mode and compare the actual persisted scores and decisions against the formal eval. Do not replace the check with two calls to the same helper.
- A shadow run can retain every image while its filter payload says some would fail. Explain that distinction when reading counts.
- Audit evidence should be retained where required. A separate HF upload or inclusion in a release is optional unless the project's guide says otherwise. An audit directory included in a package will be uploaded with that package; explain this before adding it.

## Reproduction

For a frozen release, begin with the delivered images, labels and splits. Do not rerun collection, annotation or splitting. For models, load the pinned checkpoint rather than retraining unless training reproduction is explicitly part of the deliverable.

The reproduction command should:

1. Validate prerequisites and the repository's clean-checkout requirement before expensive work.
2. Recompute scores with the final operator and evaluate the frozen selected parameters on the declared splits.
3. Compare new metrics against the pinned formal reference, with documented numeric tolerance and exact discrete counts. Record reference identity/hash and fail clearly on mismatch.
4. Package only after successful checks; then run the required integration rehearsal.

Inspect a template's hooks: a successful shell exit with no-op evaluation is not reproduction. Do not capture verbose evaluator stdout as a path without an explicit output contract. Keep reruns non-overwriting, and record the new run directory. Searching val again is a separate optional reproduction of parameter selection, not the fixed-parameter final check.

## Package and publish

Check package contents rather than inferring them from a success banner:

- Operator, required integration patch and configuration/defaults.
- Report card and a functioning reproduction recipe.
- Frozen portable dataset, selected run records, optional model and agreed audit/examples.
- Source/baseline revisions and file checksums as required by the framework.

Confirm dual-bound or other parameter semantics survive summaries; full metrics and operator defaults must remain interpretable. Check ignored local tooling is not secretly needed by fresh-clone reproduction. Do not edit generic package/lint configuration without a concrete need.

Test the integration patch against the pinned baseline using the required commands. Do not claim an independently inspected rehearsal record exists if the implementation only reports its result in the terminal.

The user normally runs publication. Verify the exact existing repository, owner, visibility and repo type; do not create a guessed repository after an authentication error. Keep credentials out of scripts, logs and Git. Use established authentication and avoid echoing tokens in commands.

Give the release upload and report/model-card upload commands according to the guide. Published release names are immutable; check before reusing one. A final commit after both uploads identifies the delivery. A browser is unnecessary: the CLI output or authenticated API can supply the revision. If unavailable, mark that receipt unverified rather than inventing it or requiring a new upload.

Update approval and delivery status only from the user's confirmation and evidence. Follow the project's specified order; a GitLab-only final status edit need not trigger repackaging when the guide intentionally makes it the last step. The received repository must remain understandable and reproducible without this personal Skill.
