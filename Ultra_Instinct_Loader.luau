--[[
This script is beta, have bug? comment, or have suggestion? comment too!😁
]]

if not isfolder("Ultra Instinct") then makefolder("Ultra Instinct") end; if not isfile("Ultra Instinct/script.txt") then local s, c = pcall(game.HttpGet, game, "https://raw.githubusercontent.com/tienxida112-blip/Workspace/refs/heads/main/Ultra_Instinct.luau ") if s and c then writefile("Ultra Instinct/script.txt", c) end end; loadstring(readfile("Ultra Instinct/script.txt"))()
