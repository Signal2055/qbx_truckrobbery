return {
    numRequiredPolice = 0, -- Signal reskin: no police in this world. The
                           -- machine response replaces the cop gate and the
                           -- dispatch — see alertPolice below.
    activationCost = 500, -- How much is the activation of the mission (clean from the bank)
    missionCooldown = 2700 * 1000, -- Timer every how many missions you can do, default is 600 seconds

    ---@class Reward
    ---@field item string
    ---@field minAmount? integer default 1
    ---@field maxAmount? integer default 1
    ---@field probability? number 0.0 to 1.0, the independent probability of the reward being present. Defaults to 1.0

    ---@type Reward[]
    -- Signal reskin: a Directorate supply convoy carries the things the chain
    -- feeds on. Rarely, a sealed case straight off the manifest.
    rewards = {
        {
            item = 'black_money',
            minAmount = 250,
            maxAmount = 450,
        },
        {
            item = 'military_hardware',
            minAmount = 1,
            maxAmount = 2,
            probability = 0.5,
        },
        {
            item = 'high_density_power_cell',
            minAmount = 1,
            maxAmount = 2,
            probability = 0.4,
        },
        {
            item = 'data_shard',
            minAmount = 1,
            maxAmount = 3,
            probability = 0.5,
        },
        {
            item = 'secure_case',
            probability = 0.08,
        }
    },
    timeToDetonation = 30, -- Time in seconds till bomb detonation after placement
    driverWeapon = `WEAPON_COMBATPISTOL`, -- Weapon of the driver
    passengerWeapon = `WEAPON_COMBATSHOTGUN`, -- Weapon of the passenger
    backPassengerWeapon = `WEAPON_TACTICALRIFLE`,
    -- Signal reskin: two convoy classes. Light logistics rolls a Future Shock
    -- Brutus; the heavy data convoy rolls the Terrorbyte — a rolling server
    -- the Directorate would rather lose a district than lose the drive.
    truckModels = { `brutus2`, `terbyte` },
    guardModel = `borg`, -- [assets]/borg_android — the convoy is crewed by machines

    truckSpawns = { -- Possible truck spawn locations
        vec4(-281.05, -617.55, 33.35, 276.51), -- Daily Globe International
        vec4(2.55, -671.9, 32.34, 181.81), -- Union Depository (1)
        vec4(-19.54, -672.65, 32.34, 183.36), -- Union Depository (2)
        vec4(-34.64, -674.35, 32.34, 177.9), -- Union Depository (3)
        vec4(147.24, -1081.15, 29.19, 1.6), -- Legion Square Bank
        vec4(-1187.67, -321.86, 37.61, 22.79), -- Rockford Hills Bank
        vec4(276.2, -172.81, 60.54, 70.45), -- Parking garage near Hawick Bank
        vec4(255.49, 278.25, 105.59, 67.0), -- Behind Pacific Bank
    },

    -- Signal reskin: no police dispatch exists. When a convoy is spotted the
    -- convoy's own beacon trips the grid — an observation lands on the
    -- spotter's record and a machine investigation rolls toward the truck.
    alertPolice = function(src, coords)
        local cid = exports.signal_core:SignalGetCitizenId(src)
        if cid then
            exports.signal_intel:SignalRecordObservation(cid, 'convoy_raid',
                vector3(coords.x, coords.y, coords.z), 75, 'convoy:manifest',
                'armored_convoy', 25)
        end
        exports.signal_intel:SignalRequestInvestigation(coords.x, coords.y, coords.z, 'convoy_raid')
    end
}
