CheckQuantity = function(number)
	number = tonumber(number)
	if type(number) == 'number' then
		number = ESX.Math.Round(number)
		if number > 0 then
			return true, number
		end
	end
	
	return false, number
end