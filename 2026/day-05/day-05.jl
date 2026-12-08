function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)
    rawdata = rawdata[1]
    rawdata = split( rawdata, " " )
    buttons = [ strip( button, ['[', ']'] ) for button in rawdata ]
    return buttons
end


function press_buttons( buttons, numbers, previous_numbers = nothing )
    string_numbers = string.( collect(0:9) )
    new_numbers = Int[]
    ii = 0

    prev_len = isnothing( previous_numbers ) ? 1 : length( previous_numbers )
    for ii in 1:prev_len

        if isnothing( previous_numbers )
            number = 0
        else
            number = previous_numbers[ii]
        end

        for button in buttons

            if button in string_numbers # Raw number press
                number = string( number ) * button
                number = parse( Int, number )

            elseif contains( button, "*" )  # Multiplication
                multiplier = parse( Int, button[2:end] )
                number *= multiplier

            elseif contains( button, "/" )  # Division
                divisor = parse( Int, button[2:end] )
                number /= divisor
                number = floor( Int, number )

            elseif contains( button, "->" ) # Replacement
                mark = findfirst( '-', button )

                number_from = button[ 1:mark-1 ]
                number_to = button[ mark+2:end ]

                number_string = string( number )
                number_string = replace( number_string, number_from => number_to )
                number = parse( Int, number_string )

            elseif contains( button, "oc" ) # To base 8
                number = digits( number, base=8 ) |> reverse
                number = parse( Int, join( number ) )

            elseif contains( button, "bk" ) # Backspace
                if number < 10
                    number = 0
                else
                    number = string( number )[ 1:end-1 ]
                    number = parse( Int, number )
                end

            end

            if !(number in new_numbers) && !(number in numbers)
                append!( new_numbers, number )
            end

            if isnothing( previous_numbers )
                number = 0
            else
                number = previous_numbers[ii]
            end

        end
    end

    return new_numbers
end

function silver()
    datapath = "2026/day-05/input.txt"

    rawdata = read_txt(datapath)
    buttons = parse_input(rawdata)

    numbers = Int[]

    # One press
    new_numbers_1 = press_buttons( buttons, numbers )
    numbers = append!( numbers, new_numbers_1 )

    # Two presses
    new_numbers_2 = press_buttons( buttons, numbers, new_numbers_1 )
    numbers = append!( numbers, new_numbers_2 )

    # # Three presses
    new_numbers_3 = press_buttons( buttons, numbers, new_numbers_2 )
    numbers = append!( numbers, new_numbers_3 )

    println( "Sum of distinct numbers: ", sum(numbers) )
end

# silver()


function press_buttons( buttons, numbers, previous_numbers = nothing )
    string_numbers = string.( collect(0:9) )
    new_numbers = Int[]
    ii = 0

    number_after_button = 0
    prev_len = isnothing( previous_numbers ) ? 1 : length( previous_numbers )
    for ii in 1:prev_len

        if isnothing( previous_numbers )
            number = 0
        else
            number = previous_numbers[ii]
        end

        for button in buttons

            if button in string_numbers # Raw number press
                number_after_button = string( number ) * button
                number_after_button = parse( Int, number_after_button )

            elseif contains( button, "*" )  # Multiplication
                multiplier = parse( Int, button[2:end] )
                number_after_button *= multiplier

            elseif contains( button, "/" )  # Division
                divisor = parse( Int, button[2:end] )
                number_after_button /= divisor
                number_after_button = floor( Int, number_after_button )

            elseif contains( button, "->" ) # Replacement
                mark = findfirst( '-', button )

                number_from = button[ 1:mark-1 ]
                number_to = button[ mark+2:end ]

                number_after_button = string( number )
                number_after_button = replace( number_after_button, number_from => number_to )
                number_after_button = parse( Int, number_after_button )

            elseif contains( button, "oc" ) # To base 8
                number_after_button = digits( number_after_button, base=8 ) |> reverse
                number_after_button = parse( Int, join( number_after_button ) )

            elseif contains( button, "bk" ) # Backspace
                if number < 10
                    number_after_button = 0
                else
                    number_after_button = string( number )[ 1:end-1 ]
                    number_after_button = parse( Int, number_after_button )
                end
            end

            if length( string(number_after_button) ) < 5

                if !(number_after_button in new_numbers) && !(number_after_button in numbers)
                    append!( new_numbers, number_after_button )
                end

                if isnothing( previous_numbers )
                    number = 0
                else
                    number = previous_numbers[ii]
                end

            else

            end





        end
    end

    return new_numbers
end

function gold()
    datapath = "2026/day-05/test_input.txt"

    rawdata = read_txt(datapath)
    buttons = parse_input(rawdata)

    numbers = Int[]
    new_numbers_curr = nothing
    new_numbers_prev = nothing

    while true
        new_numbers_curr = press_buttons( buttons, numbers, new_numbers_prev )

        if length( new_numbers_curr ) == 0
            break
        end

        numbers = append!( numbers, new_numbers_curr )
        new_numbers_prev = new_numbers_curr
    end

    # # One press
    # new_numbers_1 = press_buttons( buttons, numbers )
    # numbers = append!( numbers, new_numbers_1 )

    # # Two presses
    # new_numbers_2 = press_buttons( buttons, numbers, new_numbers_1 )
    # numbers = append!( numbers, new_numbers_2 )

    # # # Three presses
    # new_numbers_3 = press_buttons( buttons, numbers, new_numbers_2 )
    # numbers = append!( numbers, new_numbers_3 )

    println( "Sum of distinct numbers: ", sum(numbers) )
end

gold()
