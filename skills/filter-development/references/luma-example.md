# Luma: illustrative decisions, not reusable defaults

This CPU image filter used the mean Y value after RGB resizing and YUV conversion. The raw score was in 0–255, not a probability. It retained images inside an inclusive two-bound interval.

- A 100k natural-image development pool was scored for candidate inspection.
- Labeling progressed inward from both tails, in five-score intervals. A lower issue proportion in neighboring buckets motivated stopping this round near 40 and 220. This did not prove every middle image acceptable.
- The labeled val subset had 1,595 images. Another candidate pool supplied a stratified test subset of 1,000 images, with the tails oversampled.
- The user preferred recall and selected by labeled-val F2. Lower bounds 0 through 40 and upper bounds 220 through 255, both in steps of five, gave 9 × 8 = 72 pairs. The selected inclusive interval was [30,235]. These search limits and objective were project decisions.
- Synthetic brightness changes explored behavior outside the observed natural examples. Opposing bright/dark regions exposed mean-score limitations; they did not justify turning this operator into a general image-quality detector. The final val/test delivery used natural images.
- A frozen self-contained Lance dataset held images, identities, labels, splits, source/sampling information and a raw source luma score. Source scores and formal-run-qualified score writeback were different concepts; the original project retained formal predictions separately, which must not be copied as compliance with a different repository's writeback requirement.
- Formal evaluation from clean code was followed by a 64-image real-runtime score-only comparison. This was an integration check, not another estimate of classification quality.
- Reproduction began with the frozen Lance and fixed selected bounds, compared metrics, packaged the artifacts and rehearsed the integration patch. The user executed compute jobs and publication commands.

Do not carry this project's thresholds, F2 choice, quota sizes, source paths, artifact names, identities or reviewed-test history into another filter. Reuse the questions and evidence structure.
