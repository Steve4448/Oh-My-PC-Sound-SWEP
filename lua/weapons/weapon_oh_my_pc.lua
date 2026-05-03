if SERVER then
    AddCSLuaFile()
elseif CLIENT then
    SWEP.WepSelectIcon = surface.GetTextureID("weapons/vetes/oh_my_pc.vtf")
    SWEP.IconOverride = "weapons/vetes/oh_my_pc.vtf"
end

SWEP.PrintName = "OOOOH MY PC!"
SWEP.Author = "Vetes"
SWEP.Purpose = "Memes"
SWEP.Instructions = "LMB to crash!"
SWEP.ViewModel = Model("models/weapons/v_hands.mdl")
SWEP.WorldModel = Model("models/vetes/oh_my_pc_wmodel.mdl")
SWEP.Weight = 5
SWEP.Slot = 0
SWEP.SlotPos = 10
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = false
SWEP.Category = "Vetes' SWeps"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.HoldType = "normal"

SWEP.Primary.Sound			= Sound("weapons/vetes/ooooh-my-pc.wav")
SWEP.Primary.ClipSize		= -1
SWEP.Primary.DefaultClip	= -1
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "none"
SWEP.Primary.Delay = 5

SWEP.Secondary.ClipSize		= -1
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic	= false
SWEP.Secondary.Ammo			= "none"

function SWEP:Initialize()
    self:SetHoldType(self.HoldType)
    self:DrawShadow(false)
end

function SWEP:PrimaryAttack()
    self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)
    if (CLIENT) then return end
    self:GetOwner():EmitSound(self.Primary.Sound)
    timer.Create("OhMyPCKillSelf" .. self:GetOwner():SteamID(), 2.3, 1, function()
        self:GetOwner():Kill()
    end)
end

function SWEP:SecondaryAttack()

end

function SWEP:DrawWorldModel()
    if not IsValid(self:GetOwner()) then
        self:DrawModel()
    end
end

function SWEP:DrawWorldModelTranslucent()
    if not IsValid(self:GetOwner()) then
        self:DrawModel()
    end
end