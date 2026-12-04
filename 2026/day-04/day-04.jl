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
        # println(required_instructions)
        line_split = split( line, "" )
        letters_mask = line_split .!= "?"
        n_unique_letters = unique( line_split[ letters_mask ] ) |> length
        n_total_letters = sum( letters_mask )
        n_total = length( line )

        # println( line_split, "  ", letters_mask, "   ", n_unique_letters)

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

        acceptable = length( line )
        acceptable_true = length(line)
        for ii in 1:n_total
            candidate = line_split[ 1:end-ii ]
            substring = line_split[ end-ii+1:end ]

            substring_len = length( substring )
            candidate_len = length( candidate )



            println( candidate, "   ", substring )

            index_len = substring_len > candidate_len ? candidate_len : substring_len

            # if substring_len > candidate_len
            #     candidate_letters = candidate .!= "?"

            #     if length( unique( candidate[candidate_letters] )) < n_unique_letters
            #         println( "break at $ii")
            #         break
            #     end
            # end

            if candidate_len < n_unique_letters
                println( "unique break")
                break
            end

            if candidate_len > substring_len

                for jj in 1:index_len


                    # if substring_len > candidate_len
                    #     preceding_wilds = (substring[1:candidate_len] .== "?") |> sum
                    #     if candidate_len <= preceding_wilds
                    #         acceptable_true = length( candidate )
                    #         println("asd, candidate = $(acceptable_true)")
                    #         continue
                    #     end
                    # end


                    # if substring_len > candidate_len
                    #     candidate_letters = candidate .!= "?"

                    #     if length( unique( candidate[candidate_letters] )) < n_unique_letters
                    #         println( "break at $jj")
                    #         break
                    #     end
                    # end

                    println( substring[jj], " \n", candidate[jj] )
                    if substring[jj] == candidate[jj] || substring[jj] == "?" || candidate[jj] == "?"

                        acceptable = length( candidate )
                        println("asd, candidate = $(acceptable)")

                        if jj != index_len
                            continue
                        end
                    else
                        acceptable = length( line )
                        println( "no match, candidate = $(acceptable)")
                        break

                    end
                    acceptable_true = length( candidate )
                    println("asd, true = $(acceptable_true)")
                end
            else
                if candidate_len == 0
                    break
                end
                for kk in 1:substring_len
                    cand_ind = mod( kk-1, candidate_len ) + 1
                    println( substring[kk], " \n", candidate[cand_ind] )
                    if substring[kk] == candidate[cand_ind] || substring[kk] == "?" || candidate[cand_ind] == "?"

                        acceptable = length( candidate )
                        println("asd, candidate = $(acceptable)")

                        if kk != substring_len
                            continue
                        end
                    else
                        acceptable = length( line )
                        println( "no match, candidate = $(acceptable)")
                        break

                    end
                    acceptable_true = length( candidate )
                    println("asd, true = $(acceptable_true)")
                end
            end


        end
        println("acc: ", acceptable_true, "\n")
        required_instructions += acceptable_true

    end

    println( required_instructions )

end

# 7911, 8796 too high
# 7302, 7593, 7829 incorrect

silver()

function gold()
    datapath = "2026/day-04/test_input.txt"

    rawdata = read_txt(datapath)
    # _ = parse_input(rawdata)

    required_instructions = 0

    for line in rawdata
        n_unique = unique( line )
        if n_unique == 1 || n_unique == 2   # All either ? or only one defined instruction
            required_instructions += 1
            continue
        end

        required_instructions += n_unique - 1   # # For each unique instruction already legible

        # line[ line .== '?' ] = ' '
        line = strip( line, '?' )
        ind = 2
        saved = false
        while true
            if ind == length( line )
                break
            end

            char = line[ind]
            if char == '?'
                if !saved
                    required_instructions += 1
                    saved = true
                end
            else
                saved = false
            end

            ind += 1
        end
    end

    println( required_instructions )

end
