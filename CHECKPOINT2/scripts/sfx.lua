local sfx = {} --(( TÄÄ ON KANS TYÖN ALLA))--

local loadsave = require( "scripts.loadsave" )

-- taustamusalle kanava 1 --
audio.reserveChannels( 1 )

function sfx.update()
	local userdata = loadsave.userdata

	audio.setVolume( userdata.masterVolume / 100 ) -- yleinen --
	audio.setVolume( userdata.musicVolume / 100, { channel = 1 } ) -- bgm --
	for i = 2, 32 do
		audio.setVolume( userdata.sfxVolume / 100, { channel = i } ) -- Kanavat 2-32, eli ääniefektit --
	end
end


return sfx