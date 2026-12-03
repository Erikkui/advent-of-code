function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)

    rows = length(rawdata)
    cols = length( rawdata[1] )
    forest = zeros( Int, rows, cols )
    tree_row_inds = Vector{Int}(undef, 0)
    tree_col_inds = similar( tree_row_inds)
    for (ii,  line) in enumerate( rawdata )
        tree_inds_temp = findall( '#', line )
        forest[ ii, tree_inds_temp ] .= 1

        if !isempty( tree_inds_temp )
            append!( tree_col_inds, tree_inds_temp )
            append!( tree_row_inds, ii*ones( length( tree_inds_temp ) ) )
        end
    end

    tree_inds = [ tree_col_inds'; tree_row_inds' ]

    return forest, tree_inds
end


function find_nice_squares( tree_inds, forest )

    n_squares = 0
    trees = eachcol( tree_inds )
    for (ii, tree ) in enumerate( trees[ 1:end-1 ] )
        col, row = tree
        jj = 1
        while true

            if sum( forest[row, :] ) < 2    # Squares are impossible when no more than one tree in a row
                break
            end

            next_tree_col = trees[ ii+jj ][1]
            dist_to_next = next_tree_col - col   # Upper right exists by design (unless no more trees exist on that row)

            lowleft = [col, row + dist_to_next]
            lowright = [ next_tree_col, row + dist_to_next]

            if lowleft in trees && lowright in trees
                n_squares += 1
            end

            jj += 1     # Pick next tree on the same row (if exists)

            if ii+jj > length( trees ) || trees[ ii+jj ][2] != row # Next tree is not on the same row or we are out of trees
                # Move to next "upper left corner tree"
                break
            end

        end
    end

    return n_squares

end

function silver()
    datapath = "2026/day-03/input.txt"

    rawdata = read_txt(datapath)
    forest, tree_inds = parse_input(rawdata)

    squares = find_nice_squares( tree_inds, forest )

    println( squares )
end

# silver()


function remove_tree!( trees_to_check, tree )
    ininid = 1
    while true
        moti = trees_to_check[ininid]
        if moti == tree
            deleteat!( trees_to_check, ininid )
            break
        end
        ininid += 1
        if ininid > length(trees_to_check)
            break
        end
    end

    return nothing
end

# Ribale
function find_notnice_squares( tree_inds, forest )

    n_squares = 0
    trees = eachcol( tree_inds )
    corner2, corner3, corner4 = nothing, nothing, nothing
    for (ii, tree ) in enumerate( trees[ 1:end-1 ] )
        col, row = tree
        jj = 1
        trees_to_check = [ tree_inds[:, tt] for tt in eachindex(trees) ]
        while true

            next_tree = trees[ ii+jj ]
            next_tree_col, next_tree_row = next_tree

            # If the tree in question is already included in another square
            if !(next_tree in trees_to_check)
                jj += 1
                ii+jj > length( trees ) && break
                continue
            end

            # We are looking for not-nice squares, therefore if the next corner is on the
            # same row or the same column we are not interested.
            if next_tree_row == row || next_tree_col == col
                jj += 1
                ii+jj > length( trees ) && break
                continue
            end

            # Pos dx:
            # X: +x, -y, -x
            # Y: +y, +x, -y

            # Neg dx:
            # X: -x, +y, +x
            # Y: +y, +x, -y

            dist_x = next_tree_col - col
            dist_y = next_tree_row - row

            if dist_x > 0
                corner2 = tree + [ dist_x, dist_y ]
                corner3 = corner2 + [ -dist_y, dist_x ]
                corner4 = corner3 + [ -dist_x, -dist_y ]
            elseif dist_x < 0
                corner2 = tree + [ dist_x, dist_y ]
                corner3 = corner2 + [ +dist_y, -dist_x ]
                corner4 = corner3 + [ -dist_x, -dist_y ]
            end

            if corner2 in trees && corner3 in trees && corner4 in trees
                n_squares += 1

                remove_tree!( trees_to_check, corner2 )
                remove_tree!( trees_to_check, corner3 )
                remove_tree!( trees_to_check, corner4 )
            end

            jj += 1     # Pick next tree

            ii+jj > length( trees ) && break
        end
    end

    return n_squares
end




function gold()
    datapath = "2026/day-03/input.txt"

    rawdata = read_txt(datapath)
    forest, tree_inds = parse_input(rawdata)

    nice_squares = find_nice_squares( tree_inds, forest )
    notnice_squares = find_notnice_squares( tree_inds, forest )

    println( nice_squares+notnice_squares )

end

gold()
