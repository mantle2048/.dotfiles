# Sampling, labeling and selecting decisions

## Define the task first

Write what label 1 and label 0 mean and whether a positive detection rejects or passes. “Positive” describes the target property, not aesthetic approval. Label according to the user's target property, not general image quality or whether the current score passes. Freeze borderline examples in the report.

An average brightness filter cannot generally distinguish all images with the same average: a clear night scene, a scan and an exposure defect can overlap in score. A spatial artifact may require another feature or operator. Explain this limitation without automatically expanding scope or discarding a useful operating point.

## Samples and denominators

Separate the candidate/source pool from the labeled val/test subsets. A 100k development pool is not a 100k labeled validation set.

Candidate mining may combine likely positives, ordinary random samples and hard cases. Useful sources and heuristics depend on the property; caption mining is not mandatory for a pixel statistic. Record the source IDs at collection time. Respect repository rules for heavy scans and source approval.

- Val should support parameter selection and expose boundary tradeoffs. Targeted sampling is useful, but record its selection bias.
- Test should independently validate the frozen choice. It may be random or stratified; explicitly record strata, source counts, inclusion probabilities and exclusions. Oversampling tails is not a natural production distribution.
- Split by the leakage unit relevant to the source, including duplicate/near-duplicate images and synthetic parent families. Do not require entire-shard exclusion universally; document the actual strategy.
- Unselected or unmarked images are unlabeled unless the user explicitly reviewed and assigned the other class. Selecting only bad images cannot estimate a bucket's bad-image proportion.
- Existing labels need not be discarded because sampling was uneven. Preserve them, identify their selection scheme and collect an independent random supplement where needed. Avoid excluding previously selected examples and then treating the remaining sample as random from the original full bucket without accounting for that design.

Choose annotation amounts from the repository's requirements and the uncertainty at the proposed operating point. Do not impose a universal “100 per bucket” or claim that a quota proves adequacy. Cover both outcomes within each sampled region; narrow the intervals near uncertain boundaries if the score supports it.

## Selection and evaluation

Ask for the decision objective only when it is unresolved. Once settled, retain it. Never require a numerical false-positive budget from someone who has chosen a different usable objective.

For an unwanted-positive filter, define:

- TP: unwanted image rejected; FP: acceptable image rejected.
- FN: unwanted image retained; TN: acceptable image retained.
- Precision = TP / (TP + FP).
- Recall = TP / (TP + FN).
- Accuracy = (TP + TN) / N.
- F-beta = (1 + beta²) × precision × recall / (beta² × precision + recall).
- F2 = 5TP / (5TP + FP + 4FN), favoring recall more than F1.

Use the repository's undefined-denominator convention explicitly. F2 reflects a preference, not a demonstrated economic cost ratio. Maximizing accuracy alone may select “keep everything” on an imbalanced dataset; keeping everything is only correct for the acceptable examples.

Search the declared parameter domain on val, record step size and endpoints, and explain why that domain was examined. For range filters, calculate both tails together for each pair; include boundary conventions and deterministic tie handling. A drop in a bucket's bad-image proportion motivates a candidate boundary but does not establish a cumulative optimum.

Freeze the selected parameters before evaluating test. Do not optimize them again on test to claim they are test-optimal. If historical test comparisons already happened, disclose this and treat it as a viewed holdout; do not silently claim blindness or automatically order a new test dataset.

## Weighting without confusion

Always name the numerator and denominator:

- FP / N: proportion of all inputs falsely rejected.
- TP / N: proportion of all inputs correctly rejected.
- FP / (TP + FP): acceptable fraction among rejected images.
- TP / (TP + FN): recall among unwanted images.

For random sampling within strata, N_h / n_h weights can estimate counts and rates in the finite source pool. They do not automatically correct purposive annotation, generalize to a larger corpus or justify arbitrary weights. Verify stored weights against the actual selection design.

If only the rejection region is labeled, it may support an estimate of false/correct rejection per source input under appropriate sampling. It cannot identify total bad-image prevalence or whole-pool recall without information about the retained region. Do not silently assume unlabelled middle regions contain no bad images.

Label F scores as referring to their actual evaluation distribution. If selection uses labeled-sample F2 and pool-cost estimates use weights, state the distinction once. Weighted F2 is also possible with a justified sampling design and agreed objective; do not switch objectives midstream. Keep one main selection metric and present pool-cost estimates separately, rather than overwhelming the user with competing headline scores.

## Compact report order

1. Val/test sample counts and human-label class proportions; how each subset was selected.
2. Primary metric and formulas; why it matches the agreed objective.
3. Val search domain, selection result and boundary semantics.
4. Selected configuration's val/test precision, recall and primary metric; confusion counts when useful.
5. Overall correct/false rejection proportions if estimable, naming the source population and limitations.

Retain full machine-readable results even when the terminal/report omits the large search table. Describe corpus tails as tails, not as synonymous with bad images.
