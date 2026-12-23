function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)
    graph = Dict{Int, Vector{Int}}()
    n_nodes = length(rawdata)
    nodes = 1:n_nodes

    for line in rawdata
        id, connection = split(line, "-")
        id = parse(Int, id)
        connection = parse.(Int, split(connection, ","))

        if ~(id in keys(graph))
            graph[id] = Int[]
        end

        append!(graph[id], connection)

        for conn in connection
            if ~(conn in keys(graph))
                graph[conn] = Int[]
            end

            if ~(id in graph[conn])
                append!(graph[conn], id)
            end
        end
    end

    ids = tuple(Symbol.(keys(graph))...)
    inds = tuple(collect(1:length(ids))...)
    id2ind = (; zip(ids, inds)...)

    return graph, id2ind
end

function find_connections(light_ids, connections)
    connections_per_light = zeros(Int, length(light_ids))
    graph = Dict{Int, Vector{Int}}()
    connections_all = vcat(connections...)
    for (ii, id) in enumerate(light_ids)
        connections_ii = connections[ii]
        num_connections = length(num_connections)

        num_connections += count(x -> x == id, connections_all)
        connections_per_light[ii] = Int(num_connections)
    end

    return connections_per_light
end

# Version utilizing BFS
function find_middlest(graph)
    # Start node as one of the corners
    graph_keys = keys(graph)
    n_keys = length(graph_keys)
    start_ids = Int[]
    for key in graph_keys
        n_neighbors = length(graph[key])
        if n_neighbors == 2
            append!(start_ids, key)
        end
    end

    midways = Vector{Vector{Int}}(undef, 0)
    nkeys_half = ceil(Int, n_keys / 2)
    nkeys_sqrt_half = floor(Int, sqrt(n_keys) / 2)
    midways_inds = (nkeys_half - nkeys_sqrt_half):(nkeys_half + nkeys_sqrt_half)

    for start_id in start_ids
        queue = [start_id]
        visited = [start_id]
        traversal_order = Int[]

        while ~isempty(queue)
            current_node = popfirst!(queue)

            append!(traversal_order, current_node)

            for neighbor in graph[current_node]
                if ~(neighbor in visited)
                    append!(visited, neighbor)
                    append!(queue, neighbor)
                end
            end

            if length(traversal_order) == nkeys_half + nkeys_sqrt_half
                break
            end
        end

        push!(midways, traversal_order[midways_inds])
    end

    middle_light_id = intersect(midways...)
    return middle_light_id
end

function silver()
    datapath = "2026/day-06/input.txt"

    rawdata = read_txt(datapath)
    graph, ind2id = parse_input(rawdata)

    middle_light_id = find_middlest(graph)

    println("Middle light: ", middle_light_id)
end

silver()

# Too low 1246

function gold()
    datapath = "2026/day-06/test_input.txt"

    rawdata = read_txt(datapath)
    _ = parse_input(rawdata)
end
