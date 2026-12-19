include( "shared.lua" )

function ENT:Initialize()
	self:SetModel( self.Pill_Mdl )
	self:SetPlaybackRate( 1 )
	self:UseClientSideAnimation()

	self.Player = ToBasePlayer( gEntList.FindEntityByClassnameNearest( "player", self:GetPos(), 16384 ) )
	self.Player:KeyValue( "renderfx",  "5" )
	self.Player:KeyValue( "renderamt", "0" )
	self.Player:SetHealth( self.Pill_Health )
	self.Player:SetMaxSpeed( self.Pill_Speed )
	self.Player:RemoveAllItems( true )

	self.NextPrimaryFire = gpGlobals.curtime()
	self.NextSecondaryFire = gpGlobals.curtime()
	self.ReloadTime = gpGlobals.curtime()

	self:Pill_Initialize()
end

function ENT:Think()
	if ( self.Player == NULL ) or ( not self.Player:IsPlayer() ) then return end

	self:SetLocalOrigin( self.Player:GetPos() )
	self:SetLocalAngles( self.Player:GetAngles() )
	self.Player:SetMaxSpeed( self.Pill_Speed )

	if ( bit.band( self.Player.m_afButtonPressed, 1 ) == 1 ) and ( self.NextPrimaryFire < gpGlobals.curtime() ) then self:PrimaryAttack() end

	if ( bit.band( self.Player.m_afButtonPressed, 2048 ) == 2048 ) and ( self.NextSecondaryFire < gpGlobals.curtime() ) then self:SecondaryAttack() end

	if ( bit.band( self.Player.m_afButtonPressed, 8192 ) == 8192 ) and ( self.ReloadTime < gpGlobals.curtime() ) then self:Reload() end

	if ( self.NextPrimaryFire < gpGlobals.curtime() ) and ( self.NextSecondaryFire < gpGlobals.curtime() ) then
		if ( self.Player:GetGroundEntity() ~= NULL ) then
			if ( self.Player:GetViewOffset().z > 50 ) then
				local vel = self.Player:GetAbsVelocity():Length()
				if ( vel == 0 ) then self:SetSequence( self:SelectWeightedSequence( self.Pill_Ani_Idle ) )
				elseif ( vel <= self.Pill_Speed / 2 ) then self:SetSequence( self:SelectWeightedSequence( self.Pill_Ani_Walk ) )
				elseif ( vel <= self.Pill_Speed ) then self:SetSequence( self:SelectWeightedSequence( self.Pill_Ani_Run ) ) end
			else
				self:SetSequence( self:SelectWeightedSequence( self.Pill_Ani_Crouch ) )
				self.Player:SetMaxSpeed( 1 )
			end
		else self:SetSequence( self:SelectWeightedSequence( self.Pill_Ani_Jump ) ) end
	end

	if ( not self.Player:IsAlive() ) then
		if ( self.Pill_Weapon ~= nil ) then
			local inv = CreateEntityByName( self.Pill_Weapon )
			inv:SetLocalOrigin( self:GetPos() )
			inv:SetLocalAngles( self:GetAngles() )
			inv:Spawn()
		end

		self:EmitSound( self.Pill_Snd_Die )
		self:Remove()
	end

	self:Pill_Think()
end