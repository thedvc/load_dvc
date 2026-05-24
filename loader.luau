getgenv().from = function(dvcobj)
	getgenv().thedvcurl = nil
	getgenv().thedvcurl = "https://raw.githubusercontent.com/thedvc/" .. dvcobj  .. "/main/"
end


getgenv().imports = function(dvcobjf)
	getgenv().thedvcurl = getgenv().thedvcurl .. dvcobjf .. ".luau"
	local code = game:HttpGet(thedvcurl .. "?t=" .. tostring(os.time()))
	loadstring(code)()
	print(code.StatusCode)
end

