local Weapon = {}

local msAmmo = require(script.Ammo)
local msScope = require(script.Scope)

Weapon.__index = Weapon

function Weapon.new(name:string,ammo:number,canScope:boolean)
	return setmetatable({
		Name = name;
		Ammo = msAmmo.new(ammo);
		Scope = msScope.new(canScope);
		Shooting = false;
	},Weapon)
end

function Weapon:Fire()
	if self.Ammo.Count > 0 then
		if self.Shooting then warn("Still Shooting") return end
		if self.Reloading then warn("Still Reloading") return end
		self.Ammo:SetCount(self.Ammo.Count - 1)
		print(self.Ammo.Count)
		self.Shooting = true
		task.wait(.25)
		self.Shooting = false
		
		if self.Ammo.Count == 0 then warn("Cant shoot") return end
	end
end

function Weapon:Reload()
	if self.Ammo.Count < self.Ammo.MaxCount then
		if self.Reloading then warn("Still Reloading") return end
		self.Reloading = true
		task.wait(1)
		self.Reloading = false
		self.Ammo:SetCount(self.Ammo.MaxCount)
		print("Ammo: ", self.Ammo.Count)
	else
		warn("Still on max ammo")
		return
	end
end

return Weapon
