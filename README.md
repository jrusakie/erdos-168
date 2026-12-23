# The density in Erdős Problem 168

[Denominator bound (PDF)](density.pdf) · [LaTeX source](density.tex) · [Verification runs](https://github.com/jrusakie/erdos-168/actions/workflows/lean.yml)

**Partial result.** Let $F(N)$ be the largest size of a subset of the first $N$ positive integers avoiding all triples $\{n,2n,3n\}$. If the limit of $F(N)/N$ is rational, its denominator in lowest terms exceeds $2^{10^{49}}$. Whether the limit is irrational remains open.

The argument starts from the [exact formula of Li, Li and Yang](https://arxiv.org/abs/2612.11149). A change in the ordering of the exponent lattice gives a rational comparison value. The main difficulty is to show that this value differs from the limit. The proof isolates the first reversed pairs and controls cancellation by a weighted sum of 25 entries.

Theorem 1 gives a sufficient arithmetic criterion for irrationality. The two examples in Section 4 certify finite bounds. Applying the criterion to unbounded exponents would require further information about rational approximations to the logarithm of three in base two.

## Irrationality on finite strips

[Finite strips (PDF)](strips.pdf) · [LaTeX source](strips.tex) · [Lean checks](lean/SmoothDensity/Strip.lean)

Write $f(a,b)$ for the increase in the minimum corner cover when the point of weight $2^a3^b$ enters the staircase. Set $X_b=\sum_{a\ge0}2^{-a}f(a,b)$. Every finite sum $\sum_{b=4}^B w_bX_b$ with nonnegative rational weights and $w_4>0$ is irrational. In particular this holds with the density weights $3^{-b}$.

The proof finds arbitrarily long simultaneous constant blocks across any fixed selection of these rows. Two explicit column counts show that row 4 takes both values infinitely often. The finite sum has a common denominator for its digit weights. This argument leaves the infinite sum and the contribution from the first four rows unresolved.

## Verification

Run the independent arithmetic checks using Python 3.10 or later with the standard library.

```sh
python3 -I check.py
```

With Lean 4 and Lake available through Elan, run the following from the repository root.

```sh
(cd lean && lake exe cache get)
bash verify.sh
```

| Material | Scope |
|---|---|
| [Proof](density.pdf) | Periodicity, strict separation, tail estimates and the deduction of the denominator bound |
| [Bounds.lean](lean/SmoothDensity/Bounds.lean) | Integer and real logarithmic inequalities for the first example, giving the inputs for the exponent $10^{11}$ |
| [Window.lean](lean/SmoothDensity/Window.lean) | Both weighted scores from the reduced formulas in Lemma 3 |
| [check.py](check.py) | Both numerical examples, including the exponent $10^{49}$, and direct enumeration of two representative windows |
| [Strip.lean](lean/SmoothDensity/Strip.lean) | Two column counts, the rational bracket and arithmetic implications used in the strip proof |
| [verify.sh](verify.sh) | Python checks, Lean build, axiom checks and replay of the local modules |

Both main theorems have written proofs. The Lean files formalize the checks listed above. The separate [Lean development of Li, Li and Yang](https://github.com/daizisheng/erdos-168/tree/4e5caecd7ae3fc5f0a2bd89462fbe74a692caa77) establishes the input formula.

## Attribution

Juan Rusakiewicz Serna, December 2026. OpenAI Codex (GPT-6) developed the argument and prepared the manuscript, formal checks and code under the author's direction. This AI-assisted work awaits independent mathematical review. Please cite the revision you used. See [CITATION.cff](CITATION.cff) and the [original question](https://www.erdosproblems.com/168).
