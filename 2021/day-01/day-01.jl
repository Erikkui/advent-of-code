function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)
    depths = parse.( Float64, rawdata )
    return depths
end

function task1()
    datapath = "2021/day-01/test_input.txt"

    rawdata = read_txt(datapath)
    depths = parse_input(rawdata)

    diffs = diff( depths )

    positive = diffs .> 0

    n_positive = sum( positive )

    println( n_positive )

end

# task1()


function task2()
    datapath = "2021/day-01/input.txt"

    rawdata = read_txt(datapath)
    depths = parse_input(rawdata)

    window_sums = Float64[]
    start_ind = 1
    while true
        try
            window_sum = sum( depths[ start_ind:start_ind+2 ] )
            append!( window_sums, window_sum )
            start_ind += 1
        catch e
            break
        end
    end

    diffs = diff( window_sums )

    positive = diffs .> 0

    n_positive = sum( positive )

    println( n_positive )
end

task2()
