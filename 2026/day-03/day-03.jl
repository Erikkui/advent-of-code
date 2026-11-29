function read_txt(path)
    open(path, "r") do f
        rawdata = readlines(f)
        return rawdata
    end
end

function parse_input(rawdata)

    return
end

function task1()
    datapath = "2026/day-03/test_input.txt"

    rawdata = read_txt(datapath)
    _ = parse_input(rawdata)

end


function task2()
    datapath = "2026/day-03/test_input.txt"

    rawdata = read_txt(datapath)
    _ = parse_input(rawdata)

end
