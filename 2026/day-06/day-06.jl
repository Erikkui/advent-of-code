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
    return graph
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

function find_middlest(graph)
    # Start node as one of the corners
    graph_keys = keys(graph)
    start_ids = Int[]
    for key in graph_keys
        n_neighbors = length(graph[key])
        if n_neighbors == 2
            append!(start_ids, key)
        end
    end

    for start_id in start_ids
        queue = [start_id]
        visited = [start_id]
        traversal_order = Int[]
        distances = [Inf for _ in graph_keys]

        breakpoint = ceil(Int, length(graph_keys) / 2)
        while ~isempty(queue)
            current_node = popfirst!(queue)

            append!(traversal_order, current_node)

            for neighbor in graph[current_node]
                if ~(neighbor in visited)
                    append!(visited, neighbor)
                    append!(queue, neighbor)
                end
            end
        end
        println(traversal_order[breakpoint - 3:breakpoint])
    end
    return traversal_order[breakpoint]
end

function silver()
    datapath = "2026/day-06/input.txt"

    rawdata = read_txt(datapath)
    graph = parse_input(rawdata)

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
