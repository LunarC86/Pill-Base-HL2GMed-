-- shared.lua --

ENT.Base = "prop_base_pill"
ENT.Name = "Zombie Sample"

-----------------------------------------------------------

ENT.Pill_Mdl = "models/zombie/classic.mdl"

ENT.Pill_Health = 50
ENT.Pill_Speed = 60

ENT.Pill_Ani_Idle = ACT_IDLE
ENT.Pill_Ani_Walk = ACT_WALK
ENT.Pill_Ani_Run = ACT_WALK
ENT.Pill_Ani_Crouch = ACT_IDLE
ENT.Pill_Ani_Jump = ACT_IDLE

ENT.Pill_Snd_FootstepRight = "Zombie.FootstepRight"
ENT.Pill_Snd_FootstepLeft = "Zombie.FootstepLeft"
ENT.Pill_Snd_RunFootstepRight = "Zombie.FootstepRight"
ENT.Pill_Snd_RunFootstepLeft = "Zombie.FootstepLeft"
ENT.Pill_Snd_Pain = "Zombie.Pain"
ENT.Pill_Snd_Die = "Zombie.Die"


function ENT:Pill_Initialize()
	self.PrecacheSound( "Zombie.Attack" )
	self.PrecacheSound( "Zombie.AttackHit" )
	self.PrecacheSound( "Zombie.AttackMiss" )
end

function ENT:Pill_Think()
	if ( self.NextPrimaryFire > gpGlobals.curtime() ) then self.Player:SetMoveType( 0 ) else self.Player:SetMoveType( 2 ) end

	if ( not self.Player:IsAlive() ) then
		local npc = CreateEntityByName( "npc_headcrab" )
		npc:SetLocalOrigin( self.Player:EyePos() )
		npc:SetLocalAngles( self:GetAngles() )
		npc:Spawn()
	end
end

function ENT:PrimaryAttack()
	self:Pill_SetNextPrimaryFire( self:SequenceDuration( self:SelectWeightedSequence( ACT_MELEE_ATTACK1 ) ) )
	self:SetSequence( self:SelectWeightedSequence( ACT_MELEE_ATTACK1 ) )
	self:EmitSound( "Zombie.Attack" )

	local tr = trace_t()
	util.TraceHull(
		self:GetPos() + self:GetUp() * 32,
		self:GetPos() + self:GetUp() * 32 + self:GetForward() * 64,
		-Vector( 16, 16, 16 ),
		Vector( 16, 16, 16 ),
		MASK_SHOT,
		self.Player,
		0,
		tr
	)
	if tr.DidHit( tr ) then 
		tr.Entity:TakeDamage( CTakeDamageInfo(
			self,
			self,
			10,
			4,
			1
		) )
		self:EmitSound( "Zombie.AttackHit" )
	else self:EmitSound( "Zombie.AttackMiss" ) end
end