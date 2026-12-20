-- shared.lua --

local PILL = ENT

ENT.Base = "prop_base_pill"
ENT.Name = "Zombie"

-----------------------------------------------------------

PILL.Class = CLASS_ZOMBIE
PILL.Model = "models/zombie/classic.mdl"

PILL.Health = 50
PILL.Speed = 60

PILL.IdleAnimation = ACT_IDLE
PILL.WalkAnimation = ACT_WALK

PILL.FootstepLeftSound = "Zombie.FootstepLeft"
PILL.FootstepRightSound = "Zombie.FootstepRight"
PILL.PainSound = "Zombie.Pain"
PILL.DieSound = "Zombie.Die"


function PILL:InitializePill()
	self.PrecacheSound( "Zombie.Attack" )
end

function PILL:ThinkPill()
	if ( self.NextPrimaryFire > gpGlobals.curtime() ) then self.Player:SetMaxSpeed( 1 ) end

	if ( not self.Player:IsAlive() ) then
		local npc = CreateEntityByName( "npc_headcrab" )
		npc:SetLocalOrigin( self.Player:EyePos() )
		npc:SetLocalAngles( self:GetAngles() )
		npc:Spawn()
	end
end

function PILL:PrimaryAttack()
	self:SetNextPrimaryFire( self:SequenceDuration( self:SelectWeightedSequence( ACT_MELEE_ATTACK1 ) ) )
	self:StartAnimation( ACT_MELEE_ATTACK1 )
	self:EmitSound( "Zombie.Attack" )
	self:AttackMelee( 64, 16, 10, 4 )
end