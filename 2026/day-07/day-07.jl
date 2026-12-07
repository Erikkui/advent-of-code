function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)
    instructions = Dict{ String, Vector{Any} }()

    # Status values:
    # 1 = known coordinates
    # 0 = distance to another point is known
    # -1 = point is between two other points
    vertices = Vector{ String}( undef, 0 )
    coordinates = Matrix{ Float64 }( undef, 2, 0 )
    status = Vector{ Int }( undef, 0 )
    neighbors = Vector{ String }( undef, 0 )
    for line in rawdata
        line = split( line, "is" )
        key = line[1] |> strip
        push!( vertices, key )

        println( "before: ", neighbors)
        if occursin( "at", line[2] )
            line = split( line[2], " " )
            coords = parse.( Float64, split(line[end], "," ))
            coordinates = hcat( coordinates, coords )
            append!( status, 1 )

            push!( neighbors, "-" )

        elseif occursin( "from", line[2] )
            line = split( line[2], " " )
            dists = parse.( Float64, split( line[2], "," ) )
            coordinates = hcat( coordinates, dists )
            append!( status, 0 )
            println(line[end])
            push!( neighbors, line[end] )

        elseif occursin( "between", line[2] )
            line = split( line[2], " " )
            coordinates = hcat( coordinates, [NaN, NaN] )
            append!( status, -1 )
            str = line[end-2]*","*line[end]
            push!( neighbors, str )
        end
        println( "after: ", neighbors, "\n")
    end

    return vertices, coordinates, status, neighbors
end

function silver()
    datapath = "2026/day-07/test_input.txt"

    rawdata = read_txt(datapath)
    vertices, coordinates, status, neighbors = parse_input(rawdata)



end

silver()

function gold()
    datapath = "2026/day-07/test_input.txt"

    rawdata = read_txt(datapath)
    _ = parse_input(rawdata)

end

# gold()
