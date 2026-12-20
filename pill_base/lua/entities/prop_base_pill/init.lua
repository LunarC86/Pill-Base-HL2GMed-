include( "shared.lua" )

function ENT:Initialize()
	self:SetModel( self.Model )
	self:SetPlaybackRate( 1 )

	self.Player = ToBasePlayer( gEntList.FindEntityByClassnameNearest( "player", self:GetPos(), 16384 ) )
	self.Player:KeyValue( "renderfx",  "5" )
	self.Player:KeyValue( "renderamt", "0" )
	self.Player:SetHealth( self.Health )
	self.Player:RemoveAllItems( true )

	-----------------------------------------------------------

	if ( self.FootstepLeft ~= nil ) and ( self.FootstepRight ~= nil ) then
		self.PrecacheSound( self.FootstepLeft )
		self.PrecacheSound( self.FootstepRight )
	end

	if ( self.RunFootstepLeft ~= nil ) and ( self.RunFootstepRight ~= nil ) then
		self.PrecacheSound( self.RunFootstepLeft )
		self.PrecacheSound( self.RunFootstepRight )
	end

	if self.Weapon ~= nil then
		self.Equipment = CreateEntityByName( "prop_dynamic" )
		self.Equipment:SetModel( self.ModelWeapon )
		self.Equipment:Spawn()
	end

	-----------------------------------------------------------

	self.NextFootstep = 0
	self.NextPrimaryFire = 0
	self.NextSecondaryFire = 0
	self.ReloadTime = 0

	self:InitializePill()
end

function ENT:Think()
	if ( self.Player == NULL ) or ( not self.Player:IsPlayer() ) then return end

	self:SetLocalOrigin( self.Player:GetPos() )
	self:SetLocalAngles( self.Player:GetAngles() )
	self.Player:SetMaxSpeed( self.Speed )

	if ( bit.band( self.Player.m_afButtonPressed, 1 ) == 1 ) and ( self.NextPrimaryFire < gpGlobals.curtime() ) and ( self.ReloadTime < gpGlobals.curtime() ) then self:PrimaryAttack() end

	if ( bit.band( self.Player.m_afButtonPressed, 2048 ) == 2048 ) and ( self.NextSecondaryFire < gpGlobals.curtime() ) and ( self.ReloadTime < gpGlobals.curtime() ) then self:SecondaryAttack() end

	if ( bit.band( self.Player.m_afButtonPressed, 8192 ) == 8192 ) and ( self.ReloadTime < gpGlobals.curtime() ) then self:Reload() end

	if ( self.NextPrimaryFire < gpGlobals.curtime() ) and ( self.NextSecondaryFire < gpGlobals.curtime() ) and ( self.ReloadTime < gpGlobals.curtime() ) then
		if self.Player:GetGroundEntity() ~= NULL then
			if self.Player:GetViewOffset().z > 50 then
				local vel, rand = self.Player:GetAbsVelocity():Length(), random.RandomInt( 1, 2 )

				if ( vel == 0 ) and ( self.IdleAnimation ~= nil ) then self:StartAnimation( self.IdleAnimation )

				elseif ( vel <= self.Speed / 2 ) and ( self.WalkAnimation ~= nil ) or ( self.RunAnimation == nil ) then
					self:StartAnimation( self.WalkAnimation )
					if self.NextFootstep < gpGlobals.curtime() then
						self.NextFootstep = gpGlobals.curtime() + 0.8
						if rand == 1 then self:EmitSound( self.FootstepLeftSound ) else self:EmitSound( self.FootstepRightSound ) end
					end

				elseif ( vel <= self.Speed ) and ( self.RunAnimation ~= nil ) or ( self.WalkAnimation == nil ) then
					self:StartAnimation( self.RunAnimation )
					if self.NextFootstep < gpGlobals.curtime() then
						self.NextFootstep = gpGlobals.curtime() + 0.4
						if rand == 1 then self:EmitSound( self.RunFootstepLeftSound ) else self:EmitSound( self.RunFootstepRightSound ) end
					end
				end

			elseif ( self.Player:GetViewOffset().z < 50 ) and ( self.CrouchAnimation ~= nil ) then
				self:StartAnimation( self.CrouchAnimation )
				self.Player:SetMaxSpeed( 1 )
			end

		elseif ( self.Player:GetGroundEntity() == NULL ) and ( self.JumpAnimation ~= nil ) then self:StartAnimation( self.JumpAnimation ) end
	elseif self.ReloadTime > gpGlobals.curtime() then self.Player:SetMaxSpeed( 1 ) end

	if self.Weapon ~= nil then
		self.Equipment:SetLocalOrigin( self:GetBonePosition( self:LookupBone( "ValveBiped.Bip01_R_Hand" ) ) )
		self.Equipment:SetLocalAngles( self:GetAngles() )
	end

	if not self.Player:IsAlive() then
		if self.Weapon ~= nil then
			local inv = CreateEntityByName( self.Weapon )
			inv:SetLocalOrigin( self:GetPos() )
			inv:SetLocalAngles( self:GetAngles() )
			inv:Spawn()
			self.Equipment:Remove()
		end

		self:EmitSound( self.DieSound )
		self:Remove()
	end

	self:ThinkPill()
end