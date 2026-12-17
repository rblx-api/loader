-- by hyper my owner deobfuscator
 
getgenv()._bsdata0 = {
	917366728,
	"rQLyfmCJ_6RcfP-rJ_Fo3sxyvv0DnBjvwJi3Dm5KmhzjECC",
	371679762,
	1151012423,
	239250353,
	"ooBmr-EKQB8kpjUivKPA14aYnPZzG1aRjlyqlQcIrp1B4Kw",
	3567253130,
	822813361,
	"vIbJh4ZUFouYDMlI7W9h8jCv6Ca0DdOAerE7f0TJWP9J4D",
	2325306892
}
 
local response = game:HttpGet("https://luauprotect.win/v1_access_marbeg.lua/eDfvAR_LNdSzqdyDjLnp57a46FFdKwGuy0-Wee9sGX39XdeFrynWCTqLQdGsX-OROH9UYBDxbCmouNUJjyZF0hwUSj-nA-TvAAeLfu1cgQDrQBBZCyiBm07JIaZupSTvOvQRtRZiDg")
 
local result = string.sub(response, 1, 15):lower()
 
result:find("<!doctype html", 1, true)
 
warn("[LuauProtect][HTTP_HTML] Server returned HTML instead of Luau")