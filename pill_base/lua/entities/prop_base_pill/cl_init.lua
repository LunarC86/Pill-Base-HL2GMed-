include( "shared.lua" )

function ENT:Initialize()
	engine.ClientCmd( "thirdperson" )
	engine.ClientCmd( "crosshair 0" )
end