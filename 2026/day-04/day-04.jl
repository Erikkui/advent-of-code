function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)

    return
end

function silver()
    datapath = "2026/day-04/input.txt"

    rawdata = read_txt(datapath)
    # _ = parse_input(rawdata)

    required_instructions = 0
    for line in rawdata
        line_split = split( line, "" )
        letters_mask = line_split .!= "?"
        n_unique_letters = unique( line_split[ letters_mask ] ) |> length
        n_total_letters = sum( letters_mask )
        n_total = length( line )

        # All either ? or only one defined instruction
        if n_unique_letters == 0 || n_unique_letters == 1
            required_instructions += 1
            continue
        end

        # No "?"'s present
        if all( line_split .!= "?" )
            required_instructions += n_unique_letters
            continue
        end

        # Try block at a time
        blocklen = 2
        while true
            test = line_split[ end-blocklen+1:end ]
            start = 1
            while true

                start += blocklen

            end

            blocklen += 1
            if blocklen == n_total - 1
                break
            end
        end

    end


end

silver()
