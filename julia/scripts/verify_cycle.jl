#!/usr/bin/env julia

using JSON
using Printf
using PhysicalCubicCrnArb

function parse_cli_args(args)
    witness_path = joinpath(@__DIR__, "..", "..", "data", "witness_crn.json")
    cycle_label = nothing
    export_tubes = nothing
    run_all = false

    i = 1
    while i <= length(args)
        a = args[i]
        if a == "--witness"
            i += 1
            witness_path = args[i]
        elseif a == "--cycle"
            i += 1
            cycle_label = args[i]
        elseif a == "--export-tubes"
            i += 1
            export_tubes = args[i]
        elseif a == "--all"
            run_all = true
        else
            error("Unknown argument: $a")
        end
        i += 1
    end
    return (witness = witness_path, cycle = cycle_label, export_tubes = export_tubes, run_all = run_all)
end

function print_cycle_summary(r)
    tag = r["stability"] == "unstable" ? "U" : "S"
    @printf(
        "  [CERTIFIED] #%d %-4s | prec=%3d-bit | ord=(%2d,%2d) | x0=%+.9f | T=%.7f | q=%.2e | r=%.2e | rho-1 in [%+.3e,%+.3e] (%s) | minXY=(%.4f,%.4f) | %.2fs\n",
        r["index"], r["label"], r["precision_bits"], r["pt_order"], r["box_order"],
        r["x0_mid"], r["period_mid"], r["contraction_q"], r["radius"],
        r["floquet_m1_lo"], r["floquet_m1_hi"], tag,
        r["min_x_lo"], r["min_y_lo"], r["elapsed_sec"]
    )
end

function main()
    opts = parse_cli_args(ARGS)
    println("="^78)
    println("INDEPENDENT JULIA (Arblib.jl / FLINT-Arb) RIGOROUS CRN LIMIT CYCLE VERIFIER")
    println("  Witness : ", opts.witness)
    println("="^78)

    if opts.cycle !== nothing
        r = verify_cycle(opts.witness, opts.cycle)
        print_cycle_summary(r)
        if opts.export_tubes !== nothing
            write(opts.export_tubes, JSON.json(r))
            println("  Exported certified 2D tube artifact -> $(opts.export_tubes) ($(r["n_tubes"]) boxes)")
        end
    elseif opts.run_all
        t_all = time()
        records = Dict{String, Any}[]
        for lbl in EXPECTED_CYCLE_LABELS
            r = verify_cycle(opts.witness, lbl)
            print_cycle_summary(r)
            push!(records, r)
        end
        summary = verify_pairwise_disjointness(records)
        wall = time() - t_all
        println("="^78)
        @printf(
            "ALL %d / 9 CYCLES CERTIFIED + %d / 36 PAIRS STRICTLY 2D-DISJOINT + STRICTLY IN R_{>0}^2 (minXY=(%.4f,%.4f), min gap=%.3e, max q=%.2e, wall=%.2fs)\n",
            summary.n_cycles, summary.full_tube_disjoint_pairs,
            summary.global_min_x, summary.global_min_y,
            summary.min_pair_gap, summary.max_q, wall
        )
        println("="^78)
    else
        error("Usage: julia --project=julia julia/scripts/verify_cycle.jl --cycle <LABEL> [--export-tubes <FILE>] | --all")
    end
end

main()
