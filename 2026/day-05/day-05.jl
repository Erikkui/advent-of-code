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

const DISPLAY_BASE = "0000000000000000"
const DISPLAY_BASE_LEN = length( DISPLAY_BASE )

function display2num( display, pointer )
    display_number = 0
    if pointer == 1
        display_number == 0
    else
        display = display[ 1:pointer-1 ] |> join
        display_number = parse( Int, display )
    end
    return display_number
end

function num2display( num )
    num_str = string( num )
    num_len = length( num_str )
    pointer = num_len + 1
    display = num_str * DISPLAY_BASE[ pointer:end ]
    display = split( display, "" )
    return display, pointer
end

reset_display() = split( DISPLAY_BASE, "" )

function replace_display_numbers( display, pointer, A, B )
    A_inds = findall( A, .*(display...) )
    display_new = ""
    for ii in 1:pointer-1
        if ii in A_inds
            display_new = join( display_new, B )
        else
            display_new = join( display_new * display[ii] )
        end
    end
    display_new = display_new * DISPLAY_BASE[ pointer:end ]
    return split( display_new, "" )
end

function display_to_oct( display, pointer )
    num = display2num( display, pointer )

    digits_oct = digits( num, base=8 ) |> reverse
    digits_oct = string.( digits_oct... )
    digits_oct = split( digits_oct, "" )

    pointer = length( digits_oct ) + 1
    display =  vcat( digits_oct, display[ pointer:end] )

    return display, pointer
end


function press_buttons( buttons, numbers, previous_numbers = nothing )
    pointer = 1
    string_numbers = string.( collect(0:9) )
    new_numbers = Int[]
    display = nothing
    displayfun = reset_display()
    ii = 1

    prev_len = isnothing( previous_numbers ) ? 1 : length( previous_numbers )
    for ii in 1:prev_len

        for button in buttons

            if isnothing( previous_numbers)
                display = reset_display()
                pointer = 1
            else
                println("prelen ", previous_numbers)
                if ii < length( previous_numbers )
                    display = num2display( previous_numbers[ii] )
                    pointer = length( string(previous_numbers[ii]) ) + 1
                    ii += 1
                end
            end

            println(display)
            println(button)
            if button in string_numbers # Raw number press

                if pointer == 1
                    display = [ button, display[ 2:end ] ]
                else
                    display = display[1:pointer-1] * button * display[ pointer+1:end ]
                end
                pointer += 1

            elseif contains( button, "*" )  # Multiplication
                multiplier = parse( Int, button[ 2:end ] )
                new_num = display2num( display, pointer ) * multiplier
                display, pointer = num2display( new_num )

            elseif contains( button, "/" )  # Division
                divisor = parse( Int, button[ 2:end ] )
                new_num = display2num( display, pointer ) / divisor
                new_num = floor( Int, new_num )
                display, pointer = num2display( new_num )

            elseif contains( button, "->" ) # Replacement
                A = button[1]
                B = button[end]
                display = replace_display_numbers( display, pointer, A, B )

            elseif contains( button, "oc" ) # To base 8
                display, pointer = display_to_oct( display, pointer )

            elseif contains( button, "bk" ) # Backspace
                if pointer > 2
                    display = vcat( display[ 1:pointer-2 ], DISPLAY_BASE[ pointer-1:end ] )
                    pointer -= 1
                elseif pointer == 2
                    display = reset_display()
                    pointer -= 1
                end
            end

            println("display: ", display )


            number = display2num( display, pointer )

            println( number)

            if !(number in new_numbers) && !(number in numbers)
                println("Added ", number, " to ", new_numbers)
                append!( new_numbers, number )
                if isnothing( previous_numbers )
                    display = reset_display()
                else
                    display = num2display( previous_numbers[ii] )
                end
            end

            println()
        end
    end

    return new_numbers
end

function silver()
    datapath = "2026/day-05/test_input.txt"

    rawdata = read_txt(datapath)
    buttons = parse_input(rawdata)

    numbers = Int[]

    # One press
    new_numbers_1 = press_buttons( buttons, numbers )
    numbers = append!( numbers, new_numbers_1 )

    # Two presses
    new_numbers_2 = press_buttons( buttons, numbers, new_numbers_1 )
    numbers = append!( numbers, new_numbers_2 )

    # Three presses
    new_numbers_2 = press_buttons( buttons, numbers, new_numbers_2 )
    numbers = append!( numbers, new_numbers_3 )


    println(numbers)
    println( "Sum of distinct numbers: ", sum(numbers) )

end

silver()


function gold()
    datapath = "2026/day-05/test_input.txt"

    rawdata = read_txt(datapath)

    # single_press =
end

# gold()
