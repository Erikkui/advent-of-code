function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)
    instructions = Dict{String, Vector{Any}}()

    # Status values:
    # 1 = known coordinates
    # 0 = distance to another point is known
    # -1 = point is between two other points
    vertices = Vector{String}(undef, 0)
    coordinates = Matrix{Float64}(undef, 2, 0)
    status = Vector{Int}(undef, 0)
    neighbors = Vector{String}(undef, 0)
    for line in rawdata
        line = split(line, "is")
        key = line[1] |> strip
        push!(vertices, key)

        if occursin("at", line[2])
            line = split(line[2], " ")
            coords = parse.(Float64, split(line[end], ","))
            coordinates = hcat(coordinates, coords)
            append!(status, 1)

            push!(neighbors, "-")
        elseif occursin("from", line[2])
            line = split(line[2], " ")
            dists = parse.(Float64, split(line[2], ","))
            coordinates = hcat(coordinates, dists)
            append!(status, 0)
            push!(neighbors, line[end])
        elseif occursin("between", line[2])
            line = split(line[2], " ")
            coordinates = hcat(coordinates, [NaN, NaN])
            append!(status, -1)
            str = line[end - 2] * "," * line[end]
            push!(neighbors, str)
        end
    end

    return vertices, coordinates, status, neighbors
end

function _path_to_shovel(to_find, vertex_neighbor, vertices, status, neighbors)
    vertex_ind = findfirst(vertex -> vertex == vertex_neighbor, vertices)
    vertex_status = status[vertex_ind]
    if vertex_status == -1
        vertex_neighbors = neighbors[vertex_ind]
        vertex_neighbors = split(vertex_neighbors, ',')
        for ii in eachindex(vertex_neighbors)
            push!(to_find, vertex_neighbors[ii])
            _path_to_shovel(to_find, vertex_neighbors[ii], vertices, status, neighbors)
        end
    elseif vertex_status == 0
        vertex_neighbors = neighbors[vertex_ind]
        neighbor_ind = findfirst(vertex -> vertex == vertex_neighbors, vertices)
        push!(to_find, vertex_neighbors)
        _path_to_shovel(to_find, vertex_neighbors, vertices, status, neighbors)
    elseif vertex_status == 1
        return nothing
    end
end

function find_vertex_coords(vertices, coordinates, status, neighbors, vertex_to_find)
    vertex_to_find_ind = findfirst(vertex -> vertex == vertex_to_find, vertices)
    to_find = String[vertices[vertex_to_find_ind]]
    shovel_neighbors = neighbors[vertex_to_find_ind]
    shovel_neighbors = split(shovel_neighbors, ',')
    for ii in eachindex(shovel_neighbors)
        push!(to_find, shovel_neighbors[ii])
        _path_to_shovel(to_find, shovel_neighbors[ii], vertices, status, neighbors)
    end

    to_find = reverse(to_find)
    for vertex in to_find
        vertex_ind = findfirst(vert -> vert == vertex, vertices)
        vertex_status = status[vertex_ind]
        if vertex_status == 1
            continue
        elseif vertex_status == 0
            neighbor = neighbors[vertex_ind]
            neighbor_ind = findfirst(vert -> vert == neighbor, vertices)
            coordinates[:, vertex_ind] += coordinates[:, neighbor_ind]
            status[vertex_ind] = 1
        elseif vertex_status == -1
            neighbor = neighbors[vertex_ind]
            neigh1, neigh2 = split(neighbor, ',')

            n1_ind = findfirst(vert -> vert == neigh1, vertices)
            n1_coords = coordinates[:, n1_ind]

            n2_ind = findfirst(vert -> vert == neigh2, vertices)
            n2_coords = coordinates[:, n2_ind]

            coord_diff = n2_coords - n1_coords
            coord_diff_halfway = ceil.(Int, coord_diff ./ 2)

            coordinates[:, vertex_ind] = coordinates[:, n2_ind] - coord_diff_halfway
            status[vertex_ind] = 1
        end
    end

    shovel_coordinates = Int.(coordinates[:, vertex_to_find_ind])

    return shovel_coordinates
end

function silver()
    datapath = "2026/day-07/input.txt"

    rawdata = read_txt(datapath)
    vertices, coordinates, status, neighbors = parse_input(rawdata)

    shovel_location = find_vertex_coords(vertices, coordinates, status, neighbors, "SHOVEL")

    println("Shovel location: $shovel_location")
end

# silver()

function gold()
    datapath = "2026/day-07/input.txt"

    rawdata = read_txt(datapath)
    vertices, coordinates, status, neighbors = parse_input(rawdata)

    shovel_location = find_vertex_coords(vertices, coordinates, status, neighbors, "X")

    println("Shovel location: $shovel_location")
end

gold()
