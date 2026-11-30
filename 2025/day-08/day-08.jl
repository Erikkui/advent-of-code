function read_txt(path)
    open(path, "r") do f
    rawdata = readlines(f)
    return rawdata
    end
end

function parse_input(rawdata)
    rows, cols = length( rawdata ), 3
    box_coords = Matrix{Int}( undef, rows, cols )
    for (ii, row) in enumerate( rawdata )
        row = split( row, "," )
        row = parse.( Int, row )
        box_coords[ ii, : ] = row
    end
    return box_coords
end


function get_dists( coords, connections_needed=size(coords, 1)^2 )

    n_coords = size( coords, 1 )
    dists = Inf*zeros( n_coords, n_coords )

    # Upper triangular matrix of distances and e vector of 2D inds
    max_dist = -Inf
    max_dist_ind = nothing
    for (ii, point) in enumerate( eachrow(coords) )
        points_temp = @view coords[ ii+1:end, : ]
        dists_ii = [ sum( (point .- point_jj).^2 ) for point_jj in eachrow( points_temp ) ]
        dists[ii, ii+1:end] = dists_ii

        test_max = length( dists_ii ) > 0 ? maximum( dists_ii ) : -1
        if test_max > max_dist
            max_dist_arg = argmax( dists_ii )
            max_dist_ind = (ii, max_dist_arg)
            max_dist = maximum( dists_ii )
        end
    end

    # Find connections_needed smallest distances
    dists_flat = vec( dists )
    sort_inds = sortperm( dists_flat )[ 1:connections_needed ]
    dists_flat[ setdiff( 1:length(dists_flat), sort_inds ) ] .= 0
    dists = reshape( dists_flat, n_coords, n_coords )



    return dists, sort_inds, max_dist_ind
end

function find_circuits( dists, sort_inds )
    n_coords = size( dists, 1 )
    circuits = Vector{ Vector{Int} }( undef, n_coords )

    # Make circuit of each row of the distance matrix
    for (ii, row) in enumerate( eachrow( dists ) )
        circuit_temp = Int[]
        push!( circuit_temp, ii )
        connections_ii = findall( x -> x > 0, row )

        append!( circuit_temp, connections_ii )
        circuits[ii] = circuit_temp
    end

    # Join circuits which share nodes
    old_length = length( circuits )
    update_circuit_ind = 1
    last_combined = Int[]
    while true
        base_circuit = circuits[ update_circuit_ind ]

        to_check = circuits[ update_circuit_ind+1:end ]

        to_remove = Int[]
        for (to_remove_ind, circuit) in enumerate( to_check )
            # Combine circuits which are connected, into one vector
            shared_nodes = intersect( base_circuit, circuit)
            if !isempty( shared_nodes )
                base_circuit = union( base_circuit, circuit )
                append!( to_remove, update_circuit_ind+to_remove_ind )
                append!( last_combined, shared_nodes)
            end
        end

        # Remove circuits which were appended
        deleteat!( circuits, to_remove )

        # Put updated circuit as first element of the vector of circuits
        circuits[ update_circuit_ind ] = base_circuit

        update_circuit_ind += 1
        new_length = length( circuits )
        # Start from the beginning, until the length does not change anymore
        if update_circuit_ind > length( circuits )
            update_circuit_ind = 1
            if new_length == old_length
                break
            end
            old_length = new_length
        end

    end

    return circuits, last_combined
end


function silver()
    path = "2025/day-08/test_input.txt"
    rawdata = read_txt( path )
    coords = parse_input( rawdata )

    connections_needed = 10

    dists, sort_inds = get_dists( coords, connections_needed )
    circuits, shared_nodes = find_circuits( dists, sort_inds )

    circuit_lengths = [ length(circ) for circ in circuits ]
    longest_circuits = sortperm( circuit_lengths, rev=true )[1:3]

    circuit_length_prod = circuit_lengths[ longest_circuits ] |> prod

    println( circuit_length_prod )

    println( shared_nodes )

end

# silver()



function gold()

    path = "2025/day-08/test_input.txt"
    rawdata = read_txt( path )
    coords = parse_input( rawdata )

    dists, sort_inds, max_dist_ind = get_dists( coords )
    circuits, shared_nodes = find_circuits( dists, sort_inds )

    println( max_dist_ind )
end

gold()
