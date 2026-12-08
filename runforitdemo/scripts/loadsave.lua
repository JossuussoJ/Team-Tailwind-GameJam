
local loadsave = {}

local json = require("json")


--------------------------------------------------------------------------------
--tallennusdata--
--------------------------------------------------------------------------------

function loadsave.save(data, filename)

    --näpsäkkä suodatin--
    local path = system.pathForFile(
        filename,
        system.DocumentsDirectory
    )

    --vihko auki--
    local file, errorString = io.open(path, "w")

    if not file then

        print("File error: " .. errorString)
        return false

    end

    --convert--
    file:write(json.prettify(json.encode(data)))

    io.close(file)

    return true

end


--------------------------------------------------------------------------------
--lataaaaaaaa--
--------------------------------------------------------------------------------

function loadsave.load(filename)

    local path = system.pathForFile(
        filename,
        system.DocumentsDirectory
    )

    local file, errorString = io.open(path, "r")

    if not file then

        print("File error: " .. errorString)
        return nil

    end

    local contents = file:read("*a")

    io.close(file)

    local data = json.decode(contents)

    return data

end

return loadsave