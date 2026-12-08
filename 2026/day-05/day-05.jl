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

const STRING_NUMBERS = string.( collect(0:9) )

function next_number( number, button )
    number_after_button = string( number ) * button
    number_after_button = parse( Int, number_after_button )
    return number_after_button
end

function multiplication( number, button )
    multiplier = parse( Int, button[2:end] )
    number_after_button = number * multiplier
    return number_after_button
end

function division( number, button )
    divisor = parse( Int, button[2:end] )
    number_after_button = number / divisor
    number_after_button = floor( Int, number_after_button )
    return number_after_button
end

function replacement( number, button )
    mark = findfirst( '-', button )

    number_from = button[ 1:mark-1 ]
    number_to = button[ mark+2:end ]

    number_string = string( number )
    number_string = replace( number_string, number_from => number_to )
    number_after_button = parse( Int, number_string )

    return number_after_button
end

function to_base_8( number )
    number_after_button = digits( number, base=8 ) |> reverse
    number_after_button = parse( Int, join( number_after_button ) )
    return number_after_button
end

function backspace( number )
    if number < 10
        number_after_button = 0
    else
        number_after_button = string( number )[ 1:end-1 ]
        number_after_button = parse( Int, number_after_button )
    end
    return number_after_button
end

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
                number_after_button = next_number( number, button )

            elseif contains( button, "*" )  # Multiplication
                number_after_button = multiplication( number, button )

            elseif contains( button, "/" )  # Division
                number_after_button = division( number, button )

            elseif contains( button, "->" ) # Replacement
                number_after_button = replacement( number, button )

            elseif contains( button, "oc" ) # To base 8
                number_after_button = to_base_8( number )

            elseif contains( button, "bk" ) # Backspace
                number_after_button = backspace( number )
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

silver()


function do_operation( number, button )
    break_loop = false
    if button in STRING_NUMBERS # Raw number press
        number_new = next_number( number, button )
        if length( string(number_new) ) > 4
            break_loop = true
            number_new = number
        end
    elseif contains( button, "*" )  # Multiplication
        number_new = multiplication( number, button )
        if length( string(number_new) ) > 4 || number_new == 0
            break_loop = true
            number_new = number
        end

    elseif contains( button, "/" )  # Division
        number_new = division( number, button )
        # println( "div num: ", number_new )
        if length( string(number_new) ) > 4 || number_new <= 1
            break_loop = true
            # number_new = number
        end

    elseif contains( button, "->" ) # Replacement
        number_new = replacement( number, button )
        if length( string(number_new) ) > 4 || number_new == number
            break_loop = true
            number_new = number
        end

    elseif contains( button, "oc" ) # To base 8
        number_new = to_base_8( number )
        # println( "base 8 num: ", number_new )
        if length( string(number_new) ) > 4 || number_new == number
            break_loop = true
            number_new = number
        end

    elseif contains( button, "bk" ) # Backspace
        number_new = backspace( number )
        if length( string(number_new) ) > 4 || number_new == 0
            break_loop = true
            number_new = number
        end
    end

    return number_new, break_loop
end


function gold()
    datapath = "2026/day-05/input.txt"

    rawdata = read_txt(datapath)
    buttons = parse_input(rawdata)

    numbers = Int[]

    # One press
    new_numbers_1 = press_buttons( buttons, numbers )
    numbers = append!( numbers, new_numbers_1 )

    numbers2 = copy(numbers)

    while true

        for button in buttons
            for number in numbers
                old_number = number
                while true
                    number_new, break_loop = do_operation( old_number, button )

                    if break_loop
                        break
                    end

                    if !(number_new in numbers)
                        append!( numbers, number_new )
                    end
                    old_number = number_new
                end
            end
        end

        if length(numbers) == length(numbers2)
            break
        else
            numbers2 = copy(numbers)
        end

    end

    println( "Sum of distinct numbers: ", sum(numbers) )

end

gold()
