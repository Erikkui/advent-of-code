function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)
    barcodes = String[]
    for line in rawdata
        line = lstrip(line, '?')
        push!(barcodes, line)
    end
    return barcodes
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

        pattern = @view line[1:blocklen]

        # println(pattern)
        # println()
        # sleep(0.2)

        reps = ceil(Int, line_len / blocklen)
        pattern_aug = repeat(pattern, reps)

        # println(pattern)
        # println(pattern_aug)
        # println(line)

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

    return req_barcode_len
end

function find_instruction_length(barcodes)
    required_instructions = 0
    for line in barcodes
        line_split = split(line, "")
        letters_mask = line_split .!= "?"
        n_unique_letters = unique(line_split[letters_mask]) |> length
        n_total_letters = sum(letters_mask)
        n_total = length(line)

        println(line)

        # All either ? or only one defined letter
        if n_unique_letters == 0 || n_unique_letters == 1
            println(required_instructions)
            println()
            required_instructions += 1
            continue
        end

        # Try block at a time
        req_barcode_len = block_test(line_split, n_unique_letters)

        println(req_barcode_len)
        println()
        sleep(0.2)

        required_instructions += req_barcode_len
    end

    return required_instructions
end

function silver()
    datapath = "2026/day-04/test_input.txt"

    rawdata = read_txt(datapath)
    barcodes = parse_input(rawdata)

    required_instructions = find_instruction_length(barcodes)

    println("Required instructions: $required_instructions")
end

silver()

# 7911, 8796 too high
# 7302, 7593, 7790, 7829, 7835 incorrect
