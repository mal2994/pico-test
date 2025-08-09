---@diagnostic disable: lowercase-global

-- rerun the tests every x seconds:
oldupdate = _update or _update60
_update, _update60 = nil, nil
if oldupdate then oldupdate() end
_update = function()
    if t() >= 5 then
        run()
    end
end

-- all-in-one drop-in test framework:
test = function(title, f)
    local desc = function(msg, f)
        printh('✽:desc:' .. msg)
        f()
    end
    local it = function(msg, f)
        printh('✽:it:' .. msg)
        local xs = f and { f() } or {}
        if #xs > 0 then
            for i = 1, #xs do
                if xs[i] == true then
                    printh('✽:assert:true')
                else
                    printh('✽:assert:false')
                end
            end
        else
            printh('✽:pend:pend')
        end
        printh('✽:it_end')
    end
    printh('✽:test:' .. title)
    f(desc, it)
    printh('✽:test_end')
end

-- INSPECT

---@class inspect
---@field value any
---@field get fun(): any
---@field print fun()
inspect = setmetatable({
    value = nil,
}, {
    _call =
        function(v)
            inspect.value = v
        end
})

---@diagnostic disable-next-line: redundant-parameter
inspect.get = function(tbl)
    ---@diagnostic disable-next-line: redefined-local
    local function serialize(tbl, indent)
        local result = ""
        indent = indent or 0
        local formatting = ""
        for i = 1, indent do
            formatting = formatting .. "  "
        end
        if type(tbl) == "table" then
            result = result .. "{\n"
            for k, v in pairs(tbl) do
                result = result .. formatting .. "  [" .. tostring(k) .. "] = " .. serialize(v, indent + 1) .. ",\n"
            end
            result = result .. formatting .. "}"
        else
            result = result .. tostring(tbl)
        end
        return result
    end
    return serialize(tbl)
end

function inspect.print()
    local v = inspect.value
    if v then
        printh(inspect.value)
        printh("-- inspect value ^^")
    end
end

-- EQ
eq = function(t0, t1)
    if t0 == t1 then return true end
    if type(t0) ~= "table" or type(t1) ~= "table" then return t0 == t1 end
    for k, v in pairs(t0) do
        if not eq(v, t1[k]) then return false end
    end
    for k, v in pairs(t1) do
        if not eq(t0[k], v) then return false end
    end
    return true
end
