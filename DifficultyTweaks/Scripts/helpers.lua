local M = {}

local function _pprint(val, indent, visited)
    indent = indent or 0
    visited = visited or {}
    local pad = string.rep("  ", indent)

    if type(val) ~= "table" then
        if type(val) == "string" then
            return string.format("%q", val)
        end
        return tostring(val)
    end

    if visited[val] then
        return "<circular ref: " .. tostring(val) .. ">"
    end
    visited[val] = true

    local lines = { "{" }
    local child_pad = string.rep("  ", indent + 1)

    for k, v in pairs(val) do
        local key_str = type(k) == "string"
            and string.format("[%q]", k)
            or ("[" .. tostring(k) .. "]")
        local val_str = _pprint(v, indent + 1, visited)
        table.insert(lines, string.format("%s%s = %s,", child_pad, key_str, val_str))
    end

    visited[val] = nil
    table.insert(lines, pad .. "}")
    return table.concat(lines, "\n")
end

function M.pprint(val, indent, visited)
    print(_pprint(val, indent, visited))
end

function M.MergeArray(...)
    local res = {}
    for _, t in ipairs({ ... }) do
        table.move(t, 1, #t, #res + 1, res)
    end
    return res
end

function M.MergeDict(...)
    local res = {}

    for _, t in ipairs({ ... }) do
        for k, v in pairs(t) do
            res[k] = v
        end
    end

    return res
end

function M.WalkTable(t, fn, path)
    path = path == nil and "" or (path .. ".")

    for key, value in pairs(t) do
        if (type(value) == "table") then
            M.WalkTable(value, fn, path .. key)
        else
            local ret = fn(path .. key, value)
            if ret ~= nil then
                t[key] = ret
            end
        end
    end
end

function M.str_starts_with(str, prefix)
    return str:sub(1, #prefix) == prefix
end

function M.str_ends_with(str, suffix)
    return suffix == "" or str:sub(- #suffix) == suffix
end

return M
