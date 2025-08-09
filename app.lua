---@diagnostic disable: lowercase-global

range = function (start, finish, step)
    local sequence = {}
    for i=(start or 0), (finish or 0), (step or 1) do
        add(sequence, i)
    end
    return sequence
end

eq = function (a, b)
    for i, v in ipairs(a) do
        if not b or v ~= b[i] then
            return false
        end
    end
    for i, v in ipairs(b) do
        if not a or v ~= a[i] then
            return false
        end
    end
    return true
end

reduce = function (things, fn)
    local out = nil 
    for i, thing in ipairs(things) do
        out = fn(out, thing)
    end
    return out
end

map = function (things, convert)
    local mapped = {}
    foreach(things, function(thing)
        add(mapped, convert(thing))
    end)
    return mapped
end

msb = function (n)
    n = n or 0
    if n <= 1 then
        return n
    end
    return reduce(range(0, 15), function (acc, i)
        return acc or 
            ((2 ^ (i - 1) <= n and 2 ^ i > n)
            and i or false)
    end)
end
