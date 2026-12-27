function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)
    barcodes = String[]
    for line in rawdata
        # line = lstrip(line, '?')
        push!(barcodes, line)
    end
    return barcodes
end

function fill_wilds(line, pattern, blocklen)
    wild_inds = findall('?', join(pattern))
    wild_inds_shifted = copy(wild_inds)
    while true
        wild_inds_shifted = wild_inds_shifted .+ blocklen
        if any(i -> i > length(line), wild_inds_shifted)
            mask = wild_inds_shifted .<= length(line)
            wild_inds = wild_inds[mask]
            wild_inds_shifted = wild_inds_shifted[mask]
            pattern[wild_inds] = line[wild_inds_shifted]
            break
        end

        pattern[wild_inds] = line[wild_inds_shifted]
        if sum(pattern .== "?") == 0
            break
        end
    end

    return pattern
end

function block_test(line, n_unique_letters)
    line_len = length(line)
    req_barcode_len = nothing
    blocklen = n_unique_letters
    break_out = false

    while true
        if break_out
            break
        end

        pattern = line[1:blocklen]

        pattern = fill_wilds(line, pattern, blocklen)

        println("Filter:     $pattern")

        reps = ceil(Int, line_len / blocklen)
        pattern_aug = repeat(pattern, reps)

        println("Filter_aug: $pattern_aug")
        println("Barcode:    $line\n")

        for ii in 1:line_len
            pass = line[ii] == pattern_aug[ii] || line[ii] == "?" || pattern_aug[ii] == "?"
            if pass
                if ii == line_len
                    req_barcode_len = blocklen
                    break_out = true
                end

                continue
            else
                blocklen += 1
                break
            end
        end
    end

    println("Length: $req_barcode_len\n")

    return req_barcode_len
end

function find_instruction_length(barcodes)
    required_instructions = 0
    for line in barcodes
        has_wilds = findall('?', line) |> isempty
        uniques = unique(line)
        n_unique_letters = has_wilds ? length(uniques) - 1 : length(uniques)

        # println(line)

        # All either ? or only one defined letter
        if n_unique_letters == 0 || n_unique_letters == 1
            println("Length: ", 1)
            println()
            required_instructions += 1
            continue
        end

        # Try block at a time
        req_barcode_len = block_test(line_split, n_unique_letters)

        required_instructions += req_barcode_len
    end

    return required_instructions
end

function silver()
    datapath = "2026/day-04/test_input.txt"

    rawdata = read_txt(datapath)
    barcodes = parse_input(rawdata)

    tic = time()
    required_instructions = find_instruction_length(barcodes)
    tac = time()

    println(
        "Required instructions :
    $required_instructions",
        "\nRuntime: ",
        tac - tic,
    )
end

silver()

# 7911, 8796 too high
# 7302, 7593, 7613, 7790, 7829, 7833, 7835, 7842 incorrect
