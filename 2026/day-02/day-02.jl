function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)

    color_dist_map = Dict{Int, Vector{Int}}()
    dists = [6, 1, 2, 3, 4, 5]
    for color in 0:5
        color_dist_map[ color ] = dists
        dists = circshift( dists, 1 )
    end

    waypoints = Vector{Int}( undef, length( rawdata[1]))
    waypoint2num = (r=0, o=1, y=2, g=3, b=4, v=5 )
    for (ii, color) in enumerate( rawdata[1] )
        waypoints[ii] = waypoint2num[ Symbol( color ) ]
    end

    return color_dist_map, waypoints
end

function silver()
    datapath = "2026/day-02/input.txt"

    rawdata = read_txt(datapath)
    # println(rawdata)
    color_dist_map, program = parse_input(rawdata)
    # println( color_dist_map, waypoints )

    current_pos = 1
    distance = 0
    for next in program
        distance_next = color_dist_map[ current_pos ][ next+1 ]
        distance += distance_next
        current_pos = rem( current_pos+distance_next, 6 )

    end
    distance +=1

    println( distance )

end

silver()


function rearrange_program( program )
    new_program = Int[]
    for ii in [0, 5, 4, 3, 2, 1]
        temp_ind = findall( x -> x == ii, program )
        temp = program[ temp_ind ]
        append!( new_program, temp )
    end

    return new_program
end

function gold()
    datapath = "2026/day-02/input.txt"

    rawdata = read_txt(datapath)

    color_dist_map, program = parse_input(rawdata)

    program_new = rearrange_program( program )

    current_pos = 1
    distance = 0
    for next in program_new
        distance_next = color_dist_map[ current_pos ][ next+1 ]
        distance += distance_next
        current_pos = rem( current_pos+distance_next, 6 )

    end
    distance +=1

    println( distance )

end

gold()
