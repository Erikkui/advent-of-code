function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)
    seed = split( rawdata[1], " " )[2]

    start = split( rawdata[2], " " )[3]
    start = parse( Int, start )

    pwdlen = split( rawdata[3], " " )[3]
    pwdlen = parse( Int, pwdlen )

    return seed, start, pwdlen
end

function extend_seed( seed, required_len )

    seed_prev = seed
    seed_next = seed
    seedlen = length(seed)
    N = 1
    while seedlen < required_len
        new_block = seed_prev[ N:(N+N-1) ] |> reverse
        seed_next = seed_prev * new_block

        N += 1
        seedlen = length( seed_next )
        seed_prev = seed_next
    end

    return seed_next
end

function silver()
    datapath = "2026/day-08/test_input.txt"

    rawdata = read_txt(datapath)
    seed, start, pwdlen = parse_input(rawdata)

    seed_extended = extend_seed( seed, start+pwdlen )

    println( seed_extended[ start:(start + pwdlen - 1 )] )
end

silver()



function find_password( seed, req_oper, pwd_start, pwdlen )

    # req_oper:req_oper+req_oper-1 = vika palikka

    # req_oper+req_oper-1 = vikan uuden palikan vika kirjain

    # sum(1:req_oper) + seedlen = koko merkkijonon pituus

    # sum(1:req_oper) + seedlen - req_oper + 1 = vikan pätkän eka koko merkkijonossa

    # pwd_start - sum(1:req_oper) + seedlen - req_oper + 1 = etäisyys vikan pätkän ekasta koko merkkijonossa aloituskirjaimeen


    # req_oper + pwd_start - sum(1:req_oper) + seedlen - req_oper + 1 = pwd aloitus vikassa palikassa
    # = pwd_start - sum(1:req_oper) + seedlen + 1

    # pwd_start - sum(1:req_oper) + seedlen + 1 + pwdlen - 1 = pwd lopetus vikassa palikassa
    # =

    seedlen_original = length(seed)
    seed_prev = seed
    seed_next = seed
    new_block = nothing

    seedlen_temp = length( seed )
    N = 1
    while seedlen_temp < 2*req_oper + 1
        new_block = seed_prev[ N:(N+N-1) ] |> reverse
        seed_next = seed_prev * new_block

        N += 1
        seedlen_temp = length( seed_next )
        seed_prev = seed_next

        # println( seedlen_temp, "    ", 2*req_oper + 1 )
    end

    pwd_start_in_block = pwd_start - sum( 1:req_oper ) + seedlen_original + 1+1
    pwd_end_in_block = pwd_start - sum(1:req_oper) + seedlen_original + 1 + pwdlen

    println( seed_next)
    password = new_block[ pwd_start_in_block:pwd_end_in_block ]
    return password
end


function gold()
    datapath = "2026/day-08/test_input.txt"

    rawdata = read_txt(datapath)
    seed, start, pwdlen = parse_input(rawdata)

    start_actual = start + 100000000000000
    req_len = start_actual + pwdlen - 1
    seed_len = length( seed )

    # Quadratic equation solve for required number of operations
    req_oper = ( -1 + sqrt( 1 + 8*( req_len - seed_len ) ) ) / 2
    req_oper = ceil( Int, req_oper )
    println( seed_len, "   ",req_len, "   ", req_oper )

    tt = time()
    password = find_password( seed, req_oper, start_actual, pwdlen )
    println( "Exec time: ", time() - tt )
    println( password )

end

gold()
