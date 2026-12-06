local loadsave = {}

local json = require( "json" )

-- Data JSON-muotoon --
function loadsave.save( data, filename )
	
	-- Polku selville --
	local path = system.pathForFile( filename, system.DocumentsDirectory )
	local file, errorString = io.open( path, "w" )

	if not file then
		print( "File error: " .. errorString )
		return false
	else
		-- Konkreettisesti Data JSON-muotoon --
		file:write( json.prettify( json.encode( data ) ) )
		io.close( file )

		return true
	end
end

-- JSON -> Lua-taulukko --
function loadsave.load( filename )

	-- Polku selville --
	local path = system.pathForFile( filename, system.DocumentsDirectory )
	local file, errorString = io.open( path, "r" )

	if not file then
		print( "File error: " .. errorString )
	else
		-- decode -> Lua taulukko --
		local contents = file:read( "*a" )
		local data = json.decode( contents )
		io.close( file )

		return data
	end
end

return loadsave