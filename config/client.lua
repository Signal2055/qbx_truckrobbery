return {
    -- Signal reskin: the "dealer" is a fixer parked off the Stab City trailer
    -- park (TUNABLE — verify in-world). Sells convoy manifests, not narcotics.
    dealerCoords = vec4(48.05, 3696.72, 40.09, 27.5),
    routeColor = 6, -- Color of the route
    dealerModel = `s_m_y_dealer_01`, -- Model of the NPC that gives the mission

    -- Signal reskin: no mail system in this stack. The manifest ping is a
    -- local notify; the machine response lives server-side in alertPolice.
    emailNotification = function()
        lib.notify({
            title = locale('mission.sender'),
            description = locale('mission.message'),
            type = 'inform',
            duration = 8000,
        })
    end,
    guardAccuracy = 50,
    lootDuration = 5000 -- how many milliseconds it takes to loot the truck
}
