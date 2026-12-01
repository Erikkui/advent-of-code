function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)

    ids = Int[]
    for line in rawdata
        id = parse(Int, line)
        push!(ids, id)
    end

    return ids
end

function silver()
    datapath = "2026/day-01/input.txt"

    rawdata = read_txt(datapath)
    ids = parse_input(rawdata)

    unique_ids = unique(ids)
    counts = [ [ id, count( ==(id), ids ) ] for id in unique_ids ]
    counts = hcat( counts... )

    max_count_inds = sortperm( counts[ 2, : ], rev=true )[1:3]
    top_three = counts[ 1, max_count_inds ] |> prod

    println( top_three )
end

silver()

function gold()
    datapath = "2026/day-01/input.txt"

    rawdata = read_txt(datapath)
    ids = parse_input(rawdata)

    unique_ids = unique(ids)
    counts = [ [ id, count( ==(id), ids ) ] for id in unique_ids ]
    counts = hcat( counts... )

    max_count_inds = sortperm( counts[ 2, : ], rev=false )[1:3]
    top_three = counts[ 1, max_count_inds ] |> prod

    println( top_three )
end

gold()
