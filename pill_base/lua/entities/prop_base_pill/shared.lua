ENT.Type = "CBaseAnimating"
ENT.Spawnable = false

-----------------------------------------------------------

ENT.Pill_Mdl = "models/player.mdl"
ENT.Pill_Weapon = nil

ENT.Pill_Health = 100
ENT.Pill_Speed = 320
ENT.Pill_Ammo = 0

ENT.Pill_Ani_Idle = ACT_IDLE
ENT.Pill_Ani_Walk = ACT_WALK
ENT.Pill_Ani_Run = ACT_RUN
ENT.Pill_Ani_Crouch = ACT_CROUCH
ENT.Pill_Ani_Jump = ACT_JUMP

ENT.Pill_Snd_FootstepLeft = "NPC_Citizen.FootstepLeft"
ENT.Pill_Snd_FootstepRight = "NPC_Citizen.FootstepRight"
ENT.Pill_Snd_RunFootstepLeft = "NPC_Citizen.RunFootstepLeft"
ENT.Pill_Snd_RunFootstepRight = "NPC_Citizen.RunFootstepRight"
ENT.Pill_Snd_Pain = "npc_citizen.die"
ENT.Pill_Snd_Die = "npc_citizen.die"


function ENT:Pill_Initialize() end

function ENT:Pill_Think() end

function ENT:Pill_PrimaryAttack() end

function ENT:Pill_SecondaryAttack() end

function ENT:Pill_Reload() end

-----------------------------------------------------------

function ENT:Pill_SetNextPrimaryFire( time ) self.NextPrimaryFire = gpGlobals.curtime() + time end

function ENT:Pill_SetNextSecondaryFire( time ) self.NextSecondaryFire = gpGlobals.curtime() + time end
