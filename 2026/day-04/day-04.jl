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

function block_test(line, n_unique_letters)
    blocklen = n_unique_letters
    req_barcode_len = n_unique_letters
    break_while = false
    while true
        if break_while
            break
        end

        block = line[1:blocklen]

        # println("Barcode: $line")
        # println("Block: $block")

        for (ii, letter) in enumerate(block)
            test_letters = line[ii:blocklen:end]

            has_wilds = findall('?', test_letters) |> !isempty
            uniques = unique(test_letters)
            n_block_unique_letters = has_wilds ? length(uniques) - 1 : length(uniques)

            if n_block_unique_letters > 1
                blocklen += 1
                break
            else
                if letter == test_letters[1] || letter == '?' || test_letters[1] == '?'
                    if ii == blocklen
                        break_while = true
                        req_barcode_len = blocklen
                    else
                        continue
                    end
                else
                    blocklen += 1
                    break
                end
            end
        end
    end

    # println("Length: $req_barcode_len\n")

    return req_barcode_len
end

function find_instruction_length(barcodes)
    required_instructions = 0
    for line in barcodes
        has_wilds = findall('?', line) |> !isempty
        uniques = unique(line)
        n_unique_letters = has_wilds ? length(uniques) - 1 : length(uniques)

        # All either ? or only one defined letter
        if n_unique_letters == 0 || n_unique_letters == 1
            # println("Length: ", 1)
            # println()
            required_instructions += 1
            continue
        end

        # Try block at a time
        req_barcode_len = block_test(line, n_unique_letters)

        required_instructions += req_barcode_len
    end

    return required_instructions
end

function silver()
    datapath = "2026/day-04/input.txt"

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

# 7911, 8796 too high
# 7302, 7593, 7613, 7790, 7829, 7833, 7835, 7842 incorrect

# silver()

function gold()
    datapath = "2026/day-04/input.txt"

    rawdata = read_txt(datapath)
    barcodes = parse_input(rawdata)
    barcodes = [join(barcodes)]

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

gold()
