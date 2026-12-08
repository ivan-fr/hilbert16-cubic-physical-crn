#!/usr/bin/env julia

using Printf
using PhysicalCubicCrnArb

function main()
    witness_path = length(ARGS) >= 1 ? ARGS[1] : joinpath(@__DIR__, "..", "..", "data", "witness_crn.json")
    res = audit_cubic_system(witness_path)

    println("="^78)
    println("WITNESS INTEGRITY & EXACT M(3) CRN SYSTEM AUDIT (Julia + FLINT-Arb)")
    println("  Witness file          : ", witness_path)
    println("  SHA-256 (byte-exact)  : ", res.sha256)
    println("  Polynomial degrees    : deg(P) = $(res.deg_P) ($(res.n_terms_P) terms), deg(Q) = $(res.deg_Q) ($(res.n_terms_Q) terms)")
    println("  Trimolecular M(3) CRN : $(res.n_reactions) reactions (react/prod mol <= 3, k_r > 0, exact replay PASS)")
    println("  SOS Lyapunov trapping : V=(X^2+Y^2)/2, eps=1/4, R*=$(res.trapping_radius) (exact LDLT PASS)")
    @printf("  Focus F1 (1, 71/32)   : exact eq., tr = %+.6e (> 0), det = %.10f (> 0)\n",
            res.tr_f1, res.det_f1)
    @printf("  Focus F2 (31/16,31/32): exact eq., tr = %+.6e (> 0), det = %.10f (> 0)\n",
            res.tr_f2, res.det_f2)
    println("  Cycle labels present  : $(res.n_cycles) / 9 (F1_1..F1_5, F2_1..F2_4)")
    println("="^78)
end

main()
