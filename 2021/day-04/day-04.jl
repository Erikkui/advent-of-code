function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)
    called = parse.(Int, split(rawdata[1], ",") )
    boards = []
    board_row = 1
    board = zeros( Int, 5, 5 )
    for (ii, line) in enumerate( rawdata[3:end] )

        if length(line) == 0
            push!( boards, board )
            board_row = 1
            continue
        end
        row = split( line, " " )
        row = row[ row .!= "" ]
        row = parse.( Int, row )
        board[ board_row, : ] = row
        board_row += 1

        if ii == length(rawdata[3:end])
            push!( boards, board )
        end

    end

    return called, boards
end

function task1()
    datapath = "2021/day-04/input.txt"

    rawdata = read_txt(datapath)
    called, boards = parse_input(rawdata)

    binary_boards = [ Bool.( zeros(5, 5) ) for _ in eachindex(boards) ]

    println( "n_boards: ", length( boards ))

    score = nothing
    break_calling = false
    for num in called
        for (ii, board) in enumerate( boards )
            board_mask = num .== board
            binary_boards[ii][board_mask] .= 1

            # println(binary_boards[ii])

            sum_ver = sum( binary_boards[ii], dims = 1 )
            sum_hor = sum( binary_boards[ii], dims = 2 )

            if any( sum_ver .== 5 ) || any( sum_hor .== 5 )
                not_called = .~binary_boards[ii]
                sum_not_called = sum( board[not_called], dims = (1, 2) )

                println( sum_not_called, "   ", num)

                display( board )
                display( binary_boards[ii] )

                # println(sum_not_called)
                score = sum_not_called*num

                break_calling = true
                break
            end

        end

        if break_calling
            break
        end
    end

    println( score )


end

# Wrongs
# [35730] 38610

task1()


function task2()
    datapath = "2026/day-04/test_input.txt"

    rawdata = read_txt(datapath)
    _ = parse_input(rawdata)

end
