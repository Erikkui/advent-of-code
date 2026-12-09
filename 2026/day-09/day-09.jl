function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

const TRACE2NUM = Dict{ String, Int }(
        "#" => -10,
        "." => 0,
        "|" => 1,
        "-" => 2,
        "F" => 5,
        "7" => 7,
        "L" => 11,
        "J" => 13
        )

function parse_input(rawdata)
    rows = length( rawdata )
    cols = length( rawdata[1] )
    board = zeros(Int, rows, cols)
    for ( row, line ) in enumerate( rawdata )
        for ( col, trace ) in enumerate( line )
            board[ row, col ] = TRACE2NUM[ string(trace) ]
        end
    end

    return board
end

function fill_board( board )

    nrows, ncols = size( board )

     # Check corners first
    if board[1, 1] == -10
        board[1, 1] = 5
    elseif board[1, ncols] == -10
        board[1, ncols] = 7
    elseif board[nrows, 1] == -10
        board[nrows, 1] = 11
    elseif board[nrows, ncols] == -10
        board[nrows, ncols] = 13
    end

    # Loop over existing known traces, and check their neighboring positions
    trace_inds = findall( ispositive, board )

    for ind in trace_inds

    end

end

function silver()
    datapath = "2026/day-09/test_input.txt"

    rawdata = read_txt(datapath)
    board = parse_input(rawdata)

    board = fill_board( board )

    printing_time = "unknown"
    # printing_time = calculate_print_time( board )

    println( "Board takes $printing_time microseconds to print" )
end

silver()

function gold()
    datapath = "2026/day-09/test_input.txt"

    rawdata = read_txt(datapath)
    _ = parse_input(rawdata)

end
