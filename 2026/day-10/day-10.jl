function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

mutable struct CrystalMap{M, R, S}
    map::M
    robot_starts::R
    shelters::S
end

function parse_input(rawdata)

    map_specs = CrystalMap[]
    robot_starts = []
    storages = []
    map_temp = Matrix{Int}(undef, 0, length( rawdata[1] ))
    for (jj, line) in enumerate( rawdata )
        newline = zeros( Int, length(line) )

        if line == "" || jj == length( rawdata )
            spec = CrystalMap( map_temp, robot_starts, storages )
            push!( map_specs, spec )

            if jj == length( rawdata )
                break
            else
                robot_starts = []
                storages = []
                map_temp =  Matrix{Int}( undef, 0, length( rawdata[jj+1] ) )
                continue
            end
        end

        for (ii, char) in enumerate(line)
            if char == '#'
                newline[ii] = 0
            elseif char == '.'
                newline[ii] = 1
            elseif char == '@'
                newline[ii] = 1
                push!( robot_starts, (jj, ii) )
            elseif char == 'S'
                newline[ii] = 1
                push!( storages, (jj, ii) )
            end
        end

        map_temp = vcat( map_temp, newline' )
    end

    return map_specs
end


function find_instruction_number( spec::CrystalMap )

    for start_point in spec.robot_starts



    end

end


function silver()
    datapath = "2026/day-10/test_input.txt"

    rawdata = read_txt(datapath)
    map_specs = parse_input(rawdata)

    results = 1
    for spec in map_specs
        instructions_temp = find_instruction_number( spec )
        results *= instructions_temp
    end

    println( results )
end

silver()

function task2()
    datapath = "2026/day-10/test_input.txt"

    rawdata = read_txt(datapath)
    _ = parse_input(rawdata)

end
