# Workflow and completion evidence

Use these phases to orient work, not as a mandatory number of steps or a reason to redo completed work. Discovery, operator implementation and data work may iterate. Read the repository guide for its required order, commands and minimum counts.

| Phase | Work and completion evidence |
| --- | --- |
| Environment and repository | Understand development versus production runtime, inspect configuration and install the required environment. The user runs installation; use the project's package manager for checks. |
| Project initialization | Establish filter identity, binary labels and repository destinations. If initialization is one-shot and clean-checkout-only, inspect its writes before giving the command. Preserve pre-existing operator work; do not delete it blindly. Commit generated scaffolding separately if required. |
| Definition and baseline | Define the unwanted property and acceptable exceptions. Determine CPU/model/embedding approach and score semantics. Record a brief survey if required; a simple operator need not acquire a model or training stage. |
| Operator integration | Implement the operator, registration and focused tests; verify configuration fingerprint, typed outputs, skip behavior and verdict ownership. Reuse its scoring in development. |
| Candidate collection | Establish source permission and identity requirements; retain source record IDs and locators. Prepare a sampling/mining program and let the user run substantial scans on the required compute infrastructure. Keep manifests and provenance; materialize images only where access, labeling or portable delivery needs them. |
| Labeling and split design | Define the sampling scheme, leakage grouping and labeling criteria before presenting quotas. Record keep/reject decisions explicitly. Preserve earlier useful labels while separating purposively selected examples from random evaluation samples. |
| Development evaluation | Use val to select the model or decision parameters under an agreed objective. Explain tradeoffs numerically. Synthetic experiments and additional annotation answer a specific uncertainty rather than postponing delivery indefinitely. |
| Frozen dataset | Assemble the required portable dataset with image identity, image content/access, labels, split, inclusion and required provenance. Check duplicates, counts and label mappings. Freeze membership and labels before the formal evaluation; keep related originals/variants in the same split. |
| Formal evaluation | Use committed code, a pinned dataset/checkpoint and fixed selected parameters. Save configurations, scores/predictions and metrics as required by the repository. Record historical test inspection honestly. |
| Runtime agreement | Exercise a representative sample through the real runtime if required, using shadow/score-only mode. Compare by stable identity, including scores and verdicts; retain evidence. |
| Review and reproduction | Complete the report and actual approval requirements. Reproduce from frozen inputs, compare formal metrics, build the release and test its integration patch on the pinned baseline. |
| Publication | The user publishes the validated artifact and report, records the immutable revision and updates status. Verify what is accessible; do not infer success solely from a prepared upload command. |

## Branches to resolve, not assumptions to inherit

- **Model-backed:** training needs train/val separation, checkpoint identity and deterministic loading. A pretrained model without local training may not need a train split.
- **CPU heuristic:** no training or weight artifact is necessary. Keep score units explicit.
- **Shared embeddings:** verify the runtime's embedding key and whether the operator should contribute any encoder stage.
- **Two-sided or multi-parameter rules:** sweep the actual decision function. Do not funnel it into a probability or single-threshold schema without a meaningful adapter.
- **Synthetic data:** decide whether it is for training, development diagnostics or a separately reported stress test. Generated variants do not increase independent sample count like unrelated source images do.

## Reporting to the user

Lead with the decision and evidence. For an unexplained field or command, trace one concrete input to its output; avoid re-explaining the whole architecture. For evaluation reports, use the order in the evaluation reference. Do not replace existing public CLI contracts or required report fields merely to shorten prose.

When handing off a run, state its expected output path and what will be checked there. After the user returns, check that output before moving on. If the artifact is inaccessible, request only the relevant summary or error output.
