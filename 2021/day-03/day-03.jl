function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)

    numbers = Matrix{Int}( undef, 0, length( rawdata[1]) )
    for line in eachrow( rawdata )
        # println(line)
        temp = split( line[1], "" )
        temp = parse.( Int, temp )
        numbers = vcat( numbers, temp' )
    end
    return numbers
end

function bin2dec( binary )
    binary = reverse(binary)
    dec = 0
    for ii in eachindex(binary)
        dec = dec + binary[ii]*2^(ii-1)
    end
    return dec
end

function task1()
    datapath = "2021/day-03/input.txt"

    rawdata = read_txt(datapath)
    # println( rawdata)
    numbers = parse_input(rawdata)
    # println( numbers)

    n_numbers = size( numbers, 1 )
    onebits = sum( numbers, dims=1 )
    gamma_bin = onebits .> n_numbers/2
    epsilon_bin = .~gamma_bin

    gamma = bin2dec( gamma_bin)
    epsilon = bin2dec( epsilon_bin )

    println( gamma, "  ", epsilon, "   ", gamma*epsilon )
end

task1()


function task2()
    datapath = "2021/day-03/input.txt"

    rawdata = read_txt(datapath)
    # println( rawdata)
    numbers = parse_input(rawdata)
    # println( numbers)

    numbers_temp = deepcopy( numbers )
    for ii in 1:size( numbers, 2)
        col = numbers_temp[ :, ii ]
        n_numbers = length(col)
        one_common = sum( col ) >= n_numbers/2
        println( one_common)

        if one_common
            to_keep = col .== 1
            numbers_temp = numbers_temp[ to_keep, : ]
        else
            to_keep = col .== 0
            numbers_temp = numbers_temp[ to_keep, : ]
        end

        if size( numbers_temp, 1 ) == 1
            break
        end
    end
    o2 = bin2dec( numbers_temp )

    numbers_temp = deepcopy( numbers )
    for ii in 1:size( numbers, 2)
        col = numbers_temp[ :, ii ]
        n_numbers = length(col)
        one_common = sum( col ) < n_numbers/2

        if one_common
            to_keep = col .== 1
            numbers_temp = numbers_temp[ to_keep, : ]
        else
            to_keep = col .== 0
            numbers_temp = numbers_temp[ to_keep, : ]
        end

        if size( numbers_temp, 1 ) == 1
            break
        end
    end

    co2 = bin2dec( numbers_temp )

    println( o2, "   ", co2, "   ", o2*co2 )

end

task2()
