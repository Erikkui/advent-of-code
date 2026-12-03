function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)

    # How many steps away each color are from current color
    color_dist_map = Dict{Int, Vector{Int}}()
    dists = [6, 1, 2, 3, 4, 5]
    for color in 0:5
        color_dist_map[ color ] = dists
        dists = circshift( dists, 1 )
    end

    # Waypoint program from letters to numbers
    waypoints = Vector{Int}( undef, length( rawdata[1]))
    waypoint2num = (r=0, o=1, y=2, g=3, b=4, v=5 )
    for (ii, color) in enumerate( rawdata[1] )
        waypoints[ii] = waypoint2num[ Symbol( color ) ]
    end

    return color_dist_map, waypoints
end

function distance_traveled( program, color_dist_map, initial_position )
    current_pos = initial_position
    distance = 0

    # Check the distance from current position to next position, then add to total.
    # next+1 since Julia indexing starts from 1, whereas colors start from 0 (ie. red = 0)
    for next in program
        distance_next = color_dist_map[ current_pos ][ next+1 ]
        distance += distance_next
        current_pos = rem( current_pos+distance_next, 6 )
    end

    return distance
end

function silver()
    datapath = "2026/day-02/input.txt"

    rawdata = read_txt(datapath)
    color_dist_map, program = parse_input(rawdata)

    distance = distance_traveled( program, color_dist_map, 0 )

    println( distance )
end

silver()


function rearrange_program( program, start_color_dist_map )
    color_order = abs.( start_color_dist_map .- 6 )
    new_program = Int[]

    for color in color_order
        color_inds = findall( x -> x == color, program )
        furthest_colors = program[ color_inds ]
        append!( new_program, furthest_colors )
    end

    return new_program
end

function gold()
    datapath = "2026/day-02/input.txt"

    rawdata = read_txt(datapath)
    color_dist_map, program = parse_input(rawdata)

    program_new = rearrange_program( program )

    distance = distance_traveled( program_new, color_dist_map, 0 )

    println( distance )
end

gold()
