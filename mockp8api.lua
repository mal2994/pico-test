---@diagnostic disable: lowercase-global
---@see p8fns please update this list as needed, because I don't have time to add all graphics functions right now.
-- depending on your project's unit testing needs
-- you can include this file so that you can
-- perform equivalence checking of p8 function calls
-- instead of actually running them.

---@param name string
---@return fun(...): any[]
function mocker(name)
    return function(...)
        return { name, ... }
    end
end

p8 = setmetatable({}, { __index = _ENV })
p8fns = "spr,sspr,print,unpack"
for i, v in ipairs(split(p8fns)) do
    p8[v] = mocker(v)
end
-- uncomment this and run this file standalone thru headless p8 to smoke check:
-- for _, v in ipairs(p8.spr(12, 15, 16)) do printh(v) end
