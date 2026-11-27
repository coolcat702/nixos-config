Name = "kalker"
NamePretty = "Kalker Calculator"
Icon = "accessories-calculator"
Cache = false

function GetEntries(query)
	if not query or query == "" then
		return {}
	end

	local cmd = string.format("kalker '%s' 2>&1", query:gsub("'", "'\\''"))
	local handle = io.popen(cmd)
	if not handle then
		return {}
	end

	local raw_output = handle:read("*a") or ""
	handle:close()

	local result = raw_output:gsub("^%s*=%s*(.-)%s*\n.*$", "%1")
	result = result:gsub("^%s*(.-)%s*$", "%1")

	if result == "" then
		return {}
	end

	return {
		{
			Text = result,
			Subtext = "Kalker: " .. query,
			Value = result,
		},
	}
end
