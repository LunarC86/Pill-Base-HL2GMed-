-- shared.lua --

ENT.Base = "prop_base_pill"
ENT.Name = "Combine Soldier"

local PILL = ENT

-----------------------------------------------------------

PILL.Class = CLASS_COMBINE
PILL.Model = "models/combine_soldier.mdl"

PILL.Weapon = "weapon_smg1"
PILL.ClipWeapon = 45
PILL.AutomaticWeapon = true
PILL.ModelWeapon = "models/weapons/w_smg1.mdl"

PILL.Health = 50
PILL.Speed = 190

PILL.IdleAnimation = ACT_IDLE_ANGRY
PILL.WalkAnimation = ACT_WALK_RIFLE
PILL.RunAnimation = ACT_RUN_AIM_RIFLE
PILL.CrouchAnimation = ACT_CROUCHIDLE

PILL.FootstepLeftSound = "NPC_CombineS.FootstepLeft"
PILL.FootstepRightSound = "NPC_CombineS.FootstepRight"
PILL.RunFootstepLeftSound = "NPC_CombineS.RunFootstepLeft"
PILL.RunFootstepRightSound = "NPC_CombineS.RunFootstepRight"
PILL.PainSound = "NPC_MetroPolice.Pain"
PILL.DieSound = "NPC_CombineS.ElectrocuteScream"


function PILL:InitializePill()
	self.PrecacheSound( "Flesh.ImpactHard" )
	self.PrecacheSound( "Weapon_SMG1.NPC_Single" )
	self.PrecacheSound( "Weapon_SMG1.NPC_Reload" )
end

function PILL:ThinkPill()
	if ( self.NextSecondaryFire > gpGlobals.curtime() ) then self.Player:SetMaxSpeed( 1 ) end
end

function PILL:Reload()
	if self.ClipWeapon < 45 then
		self.ReloadTime = gpGlobals.curtime() + self:SequenceDuration( self:SelectWeightedSequence( ACT_RELOAD ) )
		self:StartAnimation( ACT_RELOAD )
		self:EmitSound( "Weapon_SMG1.NPC_Reload" )
		self.ClipWeapon = 45
	end
end

function PILL:PrimaryAttack()
	if self.ClipWeapon >= 1 then
		self:SetNextPrimaryFire( self:SequenceDuration( self:SelectWeightedSequence( ACT_RANGE_ATTACK_AR2 ) ) )
		self:EmitSound( "Weapon_SMG1.NPC_Single" )
		self:FireBullets( 5, "Tracer" )
		local effect = EffectData()
		effect:SetOrigin( self.Equipment:GetPos() )
		util.Effect( "MuzzleFlash", effect )
	else self:Reload() end
end

function PILL:SecondaryAttack()
	self:SetNextSecondaryFire( self:SequenceDuration( self:SelectWeightedSequence( ACT_MELEE_ATTACK1 ) ) )
	self:StartAnimation( ACT_MELEE_ATTACK1 )
	self:EmitSound( "Flesh.ImpactHard" )
	self:AttackMelee( 32, 16, 10, 4 )
end