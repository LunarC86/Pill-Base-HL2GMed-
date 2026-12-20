ENT.Type = "CBaseAnimating"
ENT.Spawnable = false

local PILL = ENT

-----------------------------------------------------------

PILL.Class = CLASS_PLAYER
PILL.Model = nil

PILL.Weapon = nil
PILL.ClipWeapon = 0
PILL.AutomaticWeapon = false
PILL.ModelWeapon = nil

PILL.Health = 0
PILL.Armor = 0
PILL.Speed = 0

PILL.AnimationType = activity
PILL.IdleAnimation = nil
PILL.WalkAnimation = nil
PILL.RunAnimation = nil
PILL.CrouchAnimation = nil
PILL.JumpAnimation = nil

PILL.FootstepLeftSound = nil
PILL.FootstepRightSound = nil
PILL.RunFootstepLeftSound = nil
PILL.RunFootstepRightSound = nil
PILL.PainSound = nil
PILL.DieSound = nil


function PILL:InitializePill() end

function PILL:ThinkPill() end

function PILL:PrimaryAttack() end

function PILL:SecondaryAttack() end

function PILL:Reload() end

-----------------------------------------------------------

function PILL:SetNextPrimaryFire( time ) self.NextPrimaryFire = gpGlobals.curtime() + time end

function PILL:SetNextSecondaryFire( time ) self.NextSecondaryFire = gpGlobals.curtime() + time end

function PILL:StartAnimation( animation ) 
	if self.AnimationType == activity then
		self:SetSequence( self:SelectWeightedSequence( animation ) )
	elseif self.AnimationType == sequence then
		self:SetSequence( self:LookupSequence( animation ) )
	end
	self:UseClientSideAnimation()
end

function PILL:AttackMelee( distance, scale, damage, type )
	local tr = trace_t()
	util.TraceHull( self:GetPos() + self:GetUp() * 32, self:GetPos() + self:GetUp() * distance + self:GetForward() * 64, -Vector( scale, scale, scale ), Vector( scale, scale, scale ), MASK_SHOT, self.Player, 0, tr )
	if tr.DidHit( tr ) then
		local ent = tr.Entity
		ent:TakeDamage( CTakeDamageInfo( self, self, damage, type, 1 ) )
	end
end

function PILL:FireBullets( damage, tracer )
	local tr = trace_t()
	util.TraceLine( self.Player:EyePos(), self.Player:EyePos() + self.Player:GetForward() * 16384, MASK_SHOT, self.Player, 0, tr )
	if tr.DidHit( tr ) then 
		local ent, effect = tr.Entity, EffectData()
		ent:TakeDamage( CTakeDamageInfo( self, self, damage, 2, 1 ) )
		effect:SetStart( self.Equipment:GetPos() )
		effect:SetOrigin( tr.endpos )
		effect:SetEntity( self )
		effect:SetScale( 2048 )
		util.Effect( tracer, effect )
	end
	self.ClipWeapon = self.ClipWeapon - 1
end
