-------- ARRETE D'ESSAYEZ DE DUMP POUR BYPASS MON ANTICHEAT TU REUSSIRA PAS ^^ --------

function CreateStatus(name, default, color, tickCallback)
	local self = {}

	self.val = default
	self.name = name
	self.default = default
	self.color = color
	self.tickCallback = tickCallback

	self.onTick = function()
		self.tickCallback(self)
	end

	self.set = function(val)
		self.val = val
	end

	self.add = function(val)
		if self.val + val > Statut.StatusMax then
			self.val = Statut.StatusMax
		else
			self.val = self.val + val
		end
	end

	self.remove = function(val)
		if self.val - val < 0 then
			self.val = 0
		else
			self.val = self.val - val
		end
	end

	self.reset = function()
		self.set(self.default)
	end

	self.getPercent = function()
		return (self.val / Statut.StatusMax) * 100
	end

	return self
end