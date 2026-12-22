-- Generic equipping routines, helper functions and outfit definitions.
require "factions/equip/generic.lua"

-- Quick hack for absence of equip_classOutfits_weapons in generic.lua
equip_classOutfits_weapons = {}

equip_classOutfits_weapons["Yacht"] = {
   {
      "Small Ion Flak Turret", "Small Flak Turret"
   }
}

equip_classOutfits_weapons["Courier"] = {
   {
      "Small Ion Flak Turret", "Small Flak Turret"
   }
}

equip_classOutfits_weapons["Freighter"] = {
   {
      num = 1;
      "Small Ion Flak Turret", "Small Flak Turret"
   },
   {
      "Small Ion Flak Turret", "Small Flak Turret"
   }
}


--[[
-- @brief Does miner pilot equipping
--
--    @param p Pilot to equip
--]]
function equip( p )
   equip_generic( p )

	 -- Debug -- printout
	 outfits = p:outfits ()
	 for _,o in ipairs(outfits) do
		slotName, slotSize = o:slot()
		-- print ( string.format("\t\t%s %s : %s", slotSize, slotName, o:name () ))
	 end
	 ws_name, ws = p:weapset( true )
	-- print ( "\tWeapon Set (true) Name: " .. ws_name )
	 for _,w in ipairs(ws) do
		-- print ( string.format ("\t\t%s", w.name ) )
	 end
	 for i = 0, 9 do
		 ws_name, ws = p:weapset( 1 )
		-- print ( string.format ( "\tWeapon Set (%i) Name: %s", i, ws_name ) )
		 for _,w in ipairs(ws) do
			-- print ( string.format ("\t\t%s", w.name ) )
		 end
	 end
end
