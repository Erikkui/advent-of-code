function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)
    directions = Char[]
    steps = Int[]
    for line in rawdata
        dir, step = split( line )
        dir = line[1]
        step = parse( Int, step )
        append!(directions, dir)
        append!(steps, step)
    end
    return directions, steps
end

function task1()
    datapath = "2021/day-02/input.txt"

    rawdata = read_txt(datapath)

    directions, steps = parse_input(rawdata)

    direction = [0, 0]

    for ii in 1:length(steps)
        dir = directions[ii]
        println(typeof(dir))
        step = steps[ii]
        # println( dir, step)
        if dir == 'f'
            direction[1] += step
        elseif dir == 'd'
            direction[2] += step
        elseif dir == 'u'
            direction[2] -= step
        end
    end
    println(prod(direction))
end

task1()

function task2()
    datapath = "2021/day-02/input.txt"

    rawdata = read_txt(datapath)

    directions, steps = parse_input(rawdata)

    direction = [0, 0]
    aim = 0

    for ii in 1:length(steps)
        dir = directions[ii]
        println(typeof(dir))
        step = steps[ii]
        # println( dir, step)
        if dir == 'f'
            direction[1] += step
            direction[2] += aim*step
        elseif dir == 'd'
            aim += step
        elseif dir == 'u'
            aim -= step
        end
    end
    println(prod(direction))
end


task2()
