Config = {}

Config.CommandPermission = 'god' -- permission level for creating new doors
Config.AdminAccess = false -- Enable admins to unlock any door
Config.AdminPermission = 'god' -- The permission needed to get AdminAccess if it is enabled
Config.Warnings = false -- if true it will show warnings in the console when certain requirements aren't met
Config.FallbackDistance = 3.0 -- Distance to fall back on when it is not set
Config.EnableSounds = true -- Enable sounds when unlocking/locking doors (doors triggered by scripts can have the sound manually disabled)
Config.EnableAnimation = true -- Enable the animation when unlocking/locking doors (doors triggered by scripts can have the animation manually disabled)
Config.SaveDoorDialog = true -- Saves the door dialogue popup between door saves
Config.PersistentDoorStates = false -- Persists the door state between server restarts
Config.PersistentSaveInternal = 60000 -- How often door states are saved to the file system, in miliseconds. 

Config.ChangeColor = false -- Change the color of the box of the popup text based on if it is locked or not
Config.DefaultColor = 'rgb(0, 0, 0)' -- The default color of the box of the popup text if Config.ChangeColor is false
Config.LockedColor = 'rgb(219 58 58)' -- The color of the box of the popup text if Config.ChangeColor is true and the door is locked
Config.UnlockedColor = 'rgb(27 195 63)' -- The color of the box of the popup text if Config.ChangeColor is true and the door is unlocked
Config.UseDoorLabelText = false -- Will use the LABEL field as the nui text instead of locked/unlocked
Config.DoorDebug = false -- Enable DRAWTEXT in the world at the coords where the door 'center' is
Config.RemoteTriggerDistance = 15.0 -- This is how far from your camera the raycast will go to try to hit something solid
Config.RemoteTriggerMinDistance = 5.0 -- This is the minimum distance required for the raycast hit to count near a door. It will take the larger two between this and 'distance' option

Config.Consumables = { ['ticket'] = 1, ['paperclip'] = 1 } -- The items will get removed once used on a door that has the item on it

--[[ -- Configuration Options
Config.DoorList['configname-identifier'] = {
	fixText = false, -- Adjusts guess of center of door
	textCoords = vector3(x, y, z) -- Set the text coordinates to a specific location
	setText = true -- Use with above setting
		distance = 2.0, -- Max interact distance
		lockpick = true, -- Alows for lockpicking
	allAuthorized = true, -- Anyone can use door
	authorizedJobs = { ['police']=0, ['bcso']=0, ['sasp]=0 } -- Authorize door access based on job grade
	authorizedGangs = { ['vagos']=0, ['ballas']=0 } -- Authorize door access based on gang grade
	authorizedCitizenIDs = { 'ABC123', 'DEF456' } -- Authorize door access based on citizenid
	items = {'item_1','item_2'} -- Authorize based on items. Must have all items in this list.
		doorLabel = 'Cloakroom', -- Label of room that shows up when nearby
		locked = true, -- Default lock state
		audioRemote = true, -- Play sound from the player instead of the door
		audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6}, -- Play sound on door lock
		audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7}, -- Play sound on door unlock
		autoLock = 1000, -- Auto lock after this many miliseconds
		doorRate = 1.0,  -- Time till auto closes? Needs more testing
	cantUnlock = true -- Set to true to not allow the player to unlock the door, only lock it. This means a script will have to trigger the unlock.
	pickable = true, -- Can use a lockpick to unlock, only need if true
	hideLabel = true, -- Set to true to hide the popup label, for hiding doors ;)
		remoteTrigger = true, -- If you want to be able to remote trigger a door with H, put this here 
} 
]]

Config.DoorStates = {}
Config.DoorList = {
	--- door1 for pacific opened with security card B
	
	{
		authorizedJobs = { ['unemployed']=0},
		objHash = -869148156,
		objHeading = 281.35,
		objCoords = vector3(1120.36, -646.36, 31.83744),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = -2023754432,
		objHeading = 135.00006103516,
		objCoords = vector3(-446.3145, 6001.389, 31.83744),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = -2023754432,
		objHeading = 225.01422119141,
		objCoords = vector3(-435.0605, 6009.784, 24.85843),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = -2023754432,
		objHeading = 134.9815826416,
		objCoords = vector3(-451.0211, 6006.034, 31.99549),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = -2023754432,
		objHeading = 45.000080108643,
		objCoords = vector3(-440.6023, 6013.479, 24.8007),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = 631614199,
		objHeading = 44.927597045898,
		objCoords = vector3(-449.1, 6015.742, 24.82108),
		locked = true,
		maxDistance = 2.0,
		fixText = false
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = 631614199,
		objHeading = 315.00006103516,
		objCoords = vector3(-455.5055, 6015.458, 24.82108),
		locked = true,
		maxDistance = 2.0,
		fixText = false
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = 631614199,
		objHeading = 315.00006103516,
		objCoords = vector3(-453.333, 6013.285, 24.82108),
		locked = true,
		maxDistance = 2.0,
		fixText = false
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = 631614199,
		objHeading = 315.00006103516,
		objCoords = vector3(-451.1761, 6011.128, 24.82108),
		locked = true,
		maxDistance = 2.0,
		fixText = false
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = 631614199,
		objHeading = 315.00006103516,
		objCoords = vector3(-448.9944, 6008.946, 24.82108),
		locked = true,
		maxDistance = 2.0,
		fixText = false
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = -2023754432,
		objHeading = 225.14221191406,
		objCoords = vector3(-437.8179, 6012.475, 24.8007),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = -2023754432,
		objHeading = 225.00004577637,
		objCoords = vector3(-443.7829, 6001.062, 24.84448),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = -1710789498,
		objHeading = 250.05,
		objCoords = vector3(612.97, 3.7, 87.95),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = -1710789498,
		objHeading = 250.04,
		objCoords = vector3(609.2, -6.66, 87.95),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = -634359790,
		objHeading = 339.8,
		objCoords = vector3(621.4, -5.21, 77.63),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = 879034500,
		objHeading = 160.02,
		objCoords = vector3(621.65, -14.99, 77.65),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = 879034500,
		objHeading = 70.01,
		objCoords = vector3(620.57, -10.72, 77.65),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = 879034500,
		objHeading = 160.21,
		objCoords = vector3(620.41, -18.4, 77.65),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = 879034500,
		objHeading = 160.05,
		objCoords = vector3(619.17, -21.8, 77.65),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = 879034500,
		objHeading = 159.97,
		objCoords = vector3(617.93, -25.2, 77.65),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = -1710789498,
		objHeading = 340.06,
		objCoords = vector3(628.97, -6.58, 77.63),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = -1710789498,
		objHeading = 340.14,
		objCoords = vector3(627.47, -10.74, 77.63),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		objHash = -1710789498,
		objHeading = 249.98,
		objCoords = vector3(640.37, -12.39, 77.63),
		locked = true,
		maxDistance = 2.0,
		fixText = true
	
	},
	-- 	ŞERİF ÇİFT KAPILILAR
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -2023754432, objHeading = 224.92175292969, objCoords = vector3(-443.5417, 6002.614, 31.86633)},
			{objHash = -2023754432, objHeading = 44.986377716064, objCoords = vector3(-445.3718, 6000.777, 31.86633)}
		},
		
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = false,
		maxDistance = 2.0,
		doors = {
			{objHash = -1501157055, objHeading = 135.00006103516, objCoords = vector3(-444.4985, 6017.06, 31.86633)},
			{objHash = -1501157055, objHeading = 315.04901123047, objCoords = vector3(-442.66, 6015.222, 31.86633)}
		},
		
	},
	
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -2023754432, objHeading = 314.95138549805, objCoords = vector3(-449.5486, 6008.556, 31.86633)},
			{objHash = -2023754432, objHeading = 134.84490966797, objCoords = vector3(-447.7093, 6006.717, 31.86633)}
		},
		
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -2023754432, objHeading = 225.07875061035, objCoords = vector3(-452.5156, 6011.426, 31.87728)},
			{objHash = -2023754432, objHeading = 45.112838745117, objCoords = vector3(-454.3589, 6009.582, 31.87728)}
		},
		
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -2023754432, objHeading = 44.901054382324, objCoords = vector3(-440.9697, 6003.875, 24.8748)},
			{objHash = -2023754432, objHeading = 225.06289672852, objCoords = vector3(-439.1431, 6005.702, 24.86486)}
		},
		
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1018783587,
		objHeading = 0.0, 
		objCoords = vector3(387.61, 792.84, 187.83)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -868087669,
		objHeading = 90.04, 
		objCoords = vector3(383.42, 797.51, 187.83)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -868087669,
		objHeading = 0.0, 
		objCoords = vector3(381.26, 795.56, 187.83)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1018783587,
		objHeading = 270.0, 
		objCoords = vector3(384.71, 795.31, 190.64)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1018783587,
		objHeading = 90.0, 
		objCoords = vector3(388.57, 799.48, 187.83)
	},

	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = 1715748964, objHeading = 0.0, objCoords = vector3(380.22, 792.86, 190.64)},
			{objHash = 1715748964, objHeading = 180.0, objCoords = vector3(378.02, 792.86, 190.64)}
		},
	},

	-- gabz_mrpd	
--	{
--		authorizedJobs = { ['cardealer']=0, ['offcardealer']=0},
--		locked = true,
--		maxDistance = 2.0,
--		doors = {
--			{objHash = 1375546106, objHeading = 315.19674682617, objCoords = vector3(-246.574, 6213.167, 32.24504)},
			
	--	},
		
--	},





{
	authorizedJobs = { ['ambulance']=0, ['offambulance']=0 },
	objHash = -1700911976,
	objHeading = 44.3,
	objCoords = vector3(-815.97, -1223.35, 7.34),
	locked = false,
	maxDistance = 2.0,
	fixText = true

},


---SANDY SHORES SHERİFF
{
	authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
	objHash = -1927754726,
	objHeading = 300.0,
	objCoords = vector3(1859.0, 3694.94, 30.41),
	locked = false,
	maxDistance = 2.0,
	fixText = true

},
{
	authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
	objHash = -1927754726,
	objHeading = 300.0,
	objCoords = vector3(1860.9, 3691.64, 30.41),
	locked = false,
	maxDistance = 2.0,
	fixText = true

},
{
	authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
	objHash = -1927754726,
	objHeading = 300.0,
	objCoords = vector3(1862.76, 3688.41, 30.41),
	locked = false,
	maxDistance = 2.0,
	fixText = true

},
{
	authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
	objHash = -1927754726,
	objHeading = 300.08,
	objCoords = vector3(1859.7, 3686.64, 30.41),
	locked = false,
	maxDistance = 2.0,
	fixText = true

},
{
	authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
	objHash = -2023754432,
	objHeading = 209.2,
	objCoords = vector3(1857.25, 3690.3, 34.42),
	locked = true,
	maxDistance = 2.0,
	fixText = true

},
{
	authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
	locked = true,
	maxDistance = 2.0,
	doors = {
		{objHash = -2023754432, objHeading = 209.1, objCoords = vector3(1849.4, 3691.21, 34.42)},
		{objHash = -2023754432, objHeading = 28.92, objCoords = vector3(1847.13, 3689.95, 34.42)}
	},
	
},

{
	authorizedJobs = { ['kriyus']=0 },
	locked = true,
	maxDistance = 10.0,
	doors = {
		{objHash = 1252997920, objHeading = 200.0, objCoords = vector3(-1846.14, 4542.42, 5.22)},
		{objHash = 1252997920, objHeading = 28.0, objCoords = vector3(-1840.64, 4544.43, 5.22)}
	},
	
},

{
	authorizedJobs = { ['kriyus']=0 }, --Richard Özel Mülk
	locked = true,
	maxDistance = 10.0,
	doors = {
		{objHash = 736699661, objHeading = 185.98, objCoords = vector3(2558.36, 6191.27, 165.49)}
	},
	
},


	-- gabz_mrpd	LOBBY RIGHT
	{
		objHash = -96679321,
		objHeading = 180.0,
		objCoords = vector3(440.5201, -986.2335, 30.82319),
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
	},
	{
		objHash = -1406685646,
		objHeading = 359.98,
		objCoords = vector3(440.52, -977.6, 30.82),
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
	},
	{
		objHash = -1406685646,
		objHeading = 0.03,
		objCoords = vector3(440.52, -986.17, 30.82),
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
	},


	-- gabz_mrpd	GARAGE ENTRANCE 1
	{
		objHash = 1830360419,
		objHeading = 269.78,
		objCoords = vector3(464.1591, -974.6656, 26.3707),
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		fixText = true
	},

	-- gabz_mrpd	GARAGE ENTRANCE 2
	{
		objHash = 1830360419,
		objHeading = 89.87,
		objCoords = vector3(464.1566, -997.5093, 26.3707),
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		fixText = true
	},
	
	-- gabz_mrpd	GARAGE ROLLER DOOR 1
	{
		objHash = 2130672747,
		objHeading = 0.0,
		objCoords = vector3(431.4119, -1000.772, 26.69661),
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 6,
		garage = true,
		slides = true,
		audioRemote = true
	},

	{
		objHash = -190780785,
		objHeading = 0.0,
		objCoords = vector3(537.32, -31.772, 71.65),
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 6,
		garage = true,
		slides = true,
		audioRemote = true
	},
	{
		objHash = -190780785,
		objHeading = 0.0,
		objCoords = vector3(533.0, -34.19, 71.7),
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 6,
		garage = true,
		slides = true,
		audioRemote = true
	},
	
	-- gabz_mrpd	GARAGE ROLLER DOOR 2
	{
		objHash = 2130672747,
		objHeading = 0.0,
		objCoords = vector3(452.3005, -1000.772, 26.69661),
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 6,
		garage = true,
		slides = true,
		audioRemote = true
	},
	
	-- gabz_mrpd	BACK GATE
	{
		objHash = -1603817716,
		objHeading = 90.0,
		objCoords = vector3(488.8948, -1017.212, 27.14935),
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 6,
		slides = true,
		audioRemote = true
	},

	-- gabz_mrpd	BACK DOORS
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -692649124, objHeading = 0.0, objCoords = vector3(467.3686, -1014.406, 26.48382)},
			{objHash = -692649124, objHeading = 180.0, objCoords = vector3(469.7743, -1014.406, 26.48382)}
		},
		
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -288803980, objHeading = 90.08, objCoords = vector3(469.44, -987.44, 30.82)},
			{objHash = -288803980, objHeading = 270.04, objCoords = vector3(469.44, -985.03, 30.82)}
		},
		
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -1547307588, objHeading = 180.05, objCoords = vector3(443.06, -998.75, 30.82)},
			{objHash = -1547307588, objHeading = 359.91, objCoords = vector3(440.74, -998.75, 30.82)}
		},
		
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -1547307588, objHeading = 359.86, objCoords = vector3(455.89, -972.25, 30.82)},
			{objHash = -1547307588, objHeading = 180.2, objCoords = vector3(458.21, -972.25, 30.82)}
		},
		
	},


	-- gabz_mrpd	MUGSHOT
	{
		objHash = -1406685646,
		objHeading = 180.0,
		objCoords = vector3(475.9539, -1010.819, 26.40639),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		fixText = true
	},

	-- gabz_mrpd	CELL ENTRANCE 1
	{
		objHash = -53345114,
		objHeading = 270.0,
		objCoords = vector3(476.6157, -1008.875, 26.48005),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.35},
		audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7}
	},

	-- gabz_mrpd	CELL ENTRANCE 2
	{
		objHash = -53345114,
		objHeading = 180.0,
		objCoords = vector3(481.0084, -1004.118, 26.48005),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.35},
		audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7}
	},

	-- gabz_mrpd	CELL 1
	{
		objHash = -53345114,
		objHeading = 0.0,
		objCoords = vector3(477.9126, -1012.189, 26.48005),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.35},
		audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7}
	},

	-- gabz_mrpd	CELL 2
	{
		objHash = -53345114,
		objHeading = 0.0,
		objCoords = vector3(480.9128, -1012.189, 26.48005),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.35},
		audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7}
	},

	-- gabz_mrpd	CELL 3
	{
		objHash = -53345114,
		objHeading = 0.0,
		objCoords = vector3(483.9127, -1012.189, 26.48005),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.35},
		audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7}
	},

	-- gabz_mrpd	CELL 4
	{
		objHash = -53345114,
		objHeading = 0.0,
		objCoords = vector3(486.9131, -1012.189, 26.48005),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.35},
		audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7}
	},

	-- gabz_mrpd	CELL 5
	{
		objHash = -53345114,
		objHeading = 180.0,
		objCoords = vector3(484.1764, -1007.734, 26.48005),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.35},
		audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7}
	},

	-- gabz_mrpd	LINEUP
	{
		objHash = -288803980,
		objHeading = 90.0,
		objCoords = vector3(479.06, -1003.173, 26.4065),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		fixText = true
	},

	-- gabz_mrpd	OBSERVATION I
	{
		objHash = -1406685646,
		objHeading = 270.0,
		objCoords = vector3(482.6694, -983.9868, 26.40548),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		fixText = true
	},

	-- gabz_mrpd	INTERROGATION I
	{
		objHash = -1406685646,
		objHeading = 270.0,
		objCoords = vector3(482.6701, -987.5792, 26.40548),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		fixText = true
	},

	-- gabz_mrpd	OBSERVATION II
	{
		objHash = -1406685646,
		objHeading = 270.0,
		objCoords = vector3(482.6699, -992.2991, 26.40548),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		fixText = true
	},

	-- gabz_mrpd	INTERROGATION II
	{
		objHash = -1406685646,
		objHeading = 270.0,
		objCoords = vector3(482.6703, -995.7285, 26.40548),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		fixText = true
	},

	-- gabz_mrpd	STASH
	{
		objHash = -692649124,
		objHeading = 134.7,
		objCoords = vector3(475.8323, -990.4839, 26.40548),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		fixText = true
	},

	-- gabz_mrpd	ARMOURY 1
	{
		objHash = -692649124,
		objHeading = 90.0,
		objCoords = vector3(479.7507, -999.629, 30.78927),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		fixText = true
	},

	-- gabz_mrpd	ARMOURY 2
	{
		objHash = -692649124,
		objHeading = 181.28,
		objCoords = vector3(487.4378, -1000.189, 30.78697),
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		fixText = true
	},

	-- gabz_mrpd	SHOOTING RANGE
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -692649124, objHeading = 0.0, objCoords = vector3(485.6133, -1002.902, 30.78697)},
			{objHash = -692649124, objHeading = 180.0, objCoords = vector3(488.0184, -1002.902, 30.78697)}
		},
	},

	-- gabz_mrpd	ROOFTOP
	{
		objCoords = vector3(464.3086, -984.5284, 43.77124),
		authorizedJobs = { ['police']=0 },
		objHeading = 90.000465393066,
		slides = false,
		lockpick = false,
		audioRemote = false,
		maxDistance = 2.0,
		garage = false,
		objHash = -692649124,
		locked = true,
		fixText = true,
	},

	{
		objCoords = vector3(-436.18, 5991.22, 31.72),
		authorizedJobs = { ['police']=0 },
		objHeading = 90.000465393066,
		lockpick = true,
		maxDistance = 2.0,
		objHash = 1346738325,
		locked = true,
		fixText = true,
	},

	{
		objCoords = vector3(-433.98, 5996.42, 31.72),
		authorizedJobs = { ['police']=0 },
		objHeading = 90.000465393066,
		lockpick = true,
		maxDistance = 2.0,
		objHash = 1346738325,
		locked = true,
		fixText = true,
	},

	{
		objCoords = vector3(-430.73, 5993.67, 31.72),
		authorizedJobs = { ['police']=0 },
		objHeading = 90.000465393066,
		slides = true,
		lockpick = true,
		maxDistance = 2.0,
		objHash = 458025182,
		locked = true,
		fixText = true,
	},

	{
		objCoords = vector3(-446.32, 6001.37, 31.83),
		authorizedJobs = { ['police']=0 },
		objHeading = 90.000465393066,
		slides = true,
		lockpick = true,
		maxDistance = 2.0,
		objHash = -829332642,
		locked = true,
		fixText = true,
	},

	{
		objCoords = vector3(-453.55, 6018.07, 31.87),
		authorizedJobs = { ['police']=0 },
		objHeading = 90.000465393066,
		slides = true,
		lockpick = true,
		maxDistance = 2.0,
		objHash = -2023754432,
		locked = true,
		fixText = true,
	},

	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = 245182344, objHeading = 0.0, objCoords = vector3(-437.69, 5996.29, 31.72)},
			{objHash = -1563799200, objHeading = 0.0, objCoords = vector3(-438.65, 5995.11, 31.72)}
		},
	},

	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = 964838196, objHeading = 0.0, objCoords = vector3(-447.63, 6007.95, 31.87)},
			{objHash = 964838196, objHeading = 0.0, objCoords = vector3(-445.03, 6007.95, 31.87)}
		},
	},

	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -111008308, objHeading = 0.0, objCoords = vector3(-444.52, 6017.02, 31.87)},
			{objHash = -1639518317, objHeading = 0.0, objCoords = vector3(-442.68, 6015.18, 31.87)}
		},
	},

	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -703073730,
		objCoords = vector3(846.46, -1314.23, 26.81),
		objHeading = 90.000465393066,
	},

	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -770740285, objHeading = 0.0, objCoords = vector3(846.51, -1306.82, 24.34)},
			{objHash = -770740285, objHeading = 0.0, objCoords = vector3(848.81, -1306.81, 24.34)}
		},
	},

	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -658747851, objHeading = 0.0, objCoords = vector3(851.52, -1306.49, 24.47)},
			{objHash = 1335311341, objHeading = 0.0, objCoords = vector3(851.52, -1303.89, 24.47)}
		},
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -340230128,
		objCoords = vector3(844.64, -1302.48, 24.32),
		objHeading = 90.000465393066,
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1033001619,
		objCoords = vector3(840.78, -1301.79, 24.47),
		objHeading = 90.000465393066,
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -471294496, objHeading = 90.07, objCoords = vector3(827.82, -1288.74, 28.43)},
			{objHash = -471294496, objHeading = 270.19, objCoords = vector3(827.87, -1291.32, 28.43)}
		},
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1920147247, 
		objHeading = 180.0, 
		objCoords = vector3(829.7, -1310.08, 28.38)
	},
	{
		authorizedJobs = { ['teuqila']=0 }, -- yeni kapı
		locked = true,
		maxDistance = 2.0,
		objHash = 993120320, 
		objHeading = 354.83, 
		objCoords = vector3(-565.17, 276.63, 83.29)
	},
	{
		authorizedJobs = { ['teuqila']=0 }, -- yeni kapı
		locked = true,
		maxDistance = 2.0,
		objHash = -626684119, 
		objHeading = 264.81, 
		objCoords = vector3(-560.24, 293.01, 82.33)
	},
	{
		authorizedJobs = { ['teuqila']=0 }, -- yeni kapı
		locked = true,
		maxDistance = 2.0,
		objHash = 993120320, 
		objHeading = 175.0, 
		objCoords = vector3(-561.29, 293.5, 87.78)
	},
	{
		authorizedJobs = { ['unicorn']=0 }, -- yeni kapı
		locked = true,
		maxDistance = 2.0,
		objHash = 311134888, 
		objHeading = 30.08, 
		objCoords = vector3(128.13, -1298.72, 29.42)
	},
	
	{
		authorizedJobs = { ['unicorn']=0 }, -- yeni garaj kapısı
		locked = true,
		maxDistance = 5.0,
		objHash = -474989714, 
		objHeading = 210.01, 
		objCoords = vector3(88.81, -1287.66, 30.27)
	},
	{
		authorizedJobs = { ['unicorn']=0 }, -- iç kapı
		locked = true,
		maxDistance = 2.0,
		objHash = -1989765534, 
		objHeading = 209.91, 
		objCoords = vector3(138.8, -1286.91, 29.38)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = 390840000, objHeading = 209.93, objCoords = vector3(134.49, -1289.4, 29.38)},
			{objHash = 390840000, objHeading = 270.19, objCoords = vector3(132.25, -1290.7, 29.38)}
		},
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = 390840000, objHeading = 209.93, objCoords = vector3(101.02, -1304.29, 35.74)},
			{objHash = 390840000, objHeading = 270.19, objCoords = vector3(103.26, -1302.99, 35.74)}
		},
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 299.99, 
		objCoords = vector3(103.92, -1288.78, 29.38)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1989765534, 
		objHeading = 300.57, 
		objCoords = vector3(100.88, -1283.7, 29.38)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 210.02, 
		objCoords = vector3(105.04, -1295.14, 29.38)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 30.0, 
		objCoords = vector3(103.24, -1309.69, 29.38)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 30.0, 
		objCoords = vector3(106.22, -1307.97, 29.38)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 30.0, 
		objCoords = vector3(109.77, -1305.93, 29.38)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1119680854, 
		objHeading = 300.0, 
		objCoords = vector3(98.22, -1306.48, 35.75)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 264170356, 
		objHeading = 30.0, 
		objCoords = vector3(137.65, -1287.55, 22.81)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 300.0, 
		objCoords = vector3(122.61, -1292.3, 21.56)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 30.0, 
		objCoords = vector3(124.82, -1299.19, 21.56)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 210.0, 
		objCoords = vector3(121.72, -1300.98, 21.55)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 300.02, 
		objCoords = vector3(116.75, -1295.68, 21.55)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 120.02, 
		objCoords = vector3(113.87, -1290.67, 21.55)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 210.00, 
		objCoords = vector3(111.91, -1284.0, 21.56)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 30.00, 
		objCoords = vector3(115.01, -1282.21, 21.55)
	},
	{
		authorizedJobs = { ['unicorn']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 390840000, 
		objHeading = 120.00, 
		objCoords = vector3(119.74, -1287.29, 21.55)
	},
	{
		authorizedJobs = { ['ambulance']=0 }, -- gündüz gece ev
		locked = true,
		maxDistance = 2.0,
		objHash = -607040053, 
		objHeading = 35.25, 
		objCoords = vector3(-1149.71, -1521.09, 10.76)
	},

---- ########## İSKELE BAR FİGHT CLUB ########
	{
		authorizedJobs = { ['iskelebar']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -249203650, 
		objHeading = 354.99, 
		objCoords = vector3(923.2, -1806.81, 25.14)
	},
	{
		authorizedJobs = { ['iskelebar']=0 }, 
		locked = true,
		maxDistance = 2.0,
		objHash = -249203650, 
		objHeading = 354.99, 
		objCoords = vector3(928.06, -1787.57, 30.97)
	},
	{
		authorizedJobs = { ['iskelebar']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = 2140720422, objHeading = 330.38, objCoords = vector3(917.01, -1808.66, 25.09)},
			{objHash = 2140720422, objHeading = 150.16, objCoords = vector3(919.66, -1810.17, 25.09)}
		},
	},
	{
		authorizedJobs = { ['iskelebar']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 2140720422, 
		objHeading = 240.51, 
		objCoords = vector3(908.29, -1813.5, 25.01)
	},
---- ########## İSKELE BAR FİGHT CLUB ########

---- ########## İSKELE BAR SAHİL CLUB ########
	{
		authorizedJobs = { ['iskelebar']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 1462359845, 
		objHeading = 139.43, 
		objCoords = vector3(-3055.35, 96.56, 12.96)
	},
	{
		authorizedJobs = { ['iskelebar']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 1639387890, 
		objHeading = 49.79, 
		objCoords = vector3(-3041.7, 93.81, 12.5)
	},
	{
		authorizedJobs = { ['iskelebar']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = 1462359845, 
		objHeading = 140.08, 
		objCoords = vector3(-3034.36, 79.23, 12.97)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -502195954, 
		objHeading = 270.11, 
		objCoords = vector3(848.72, -1284.9, 28.3)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 10.0,
		objHash = 836255965, 
		objHeading = 180.0, 
		objCoords = vector3(855.4, -1288.51, 31.53)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1765048490, 
		objHeading = 27.57, 
		objCoords = vector3(1855.69, 3683.93, 34.6)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1297471157, 
		objHeading = 209.7, 
		objCoords = vector3(1850.11, 3685.63, 34.39)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1297471157, 
		objHeading = 30.16, 
		objCoords = vector3(1858.48, 3690.46, 34.39)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1297471157, 
		objHeading = 299.79, 
		objCoords = vector3(1854.5, 3691.1, 34.39)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -712085785, 
		objHeading = 119.83, 
		objCoords = vector3(1845.17, 3690.46, 34.39)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1491332605, 
		objHeading = 30.54, 
		objCoords = vector3(1849.96, 3693.9, 34.37)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1491332605, 
		objHeading = 30.19, 
		objCoords = vector3(1852.89, 3695.59, 34.37)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1491332605, 
		objHeading = 300.0, 
		objCoords = vector3(1856.94, 3695.6, 34.37)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2002725619, 
		objHeading = 30.0, 
		objCoords = vector3(1852.82, 3699.38, 34.42)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		slides = true,
		garage = true,
		fixText = false,
		maxDistance = 5.0,
		objHash = -768779561, 
		objHeading = 29.63, 
		objCoords = vector3(1859.06, 3715.47, 32.5)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1297471157, 
		objHeading = 209.71, 
		objCoords = vector3(1853.12, 3686.07, 29.99)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2063446532, 
		objHeading = 211.81, 
		objCoords = vector3(1851.18, 3689.42, 29.99)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1297471157, 
		objHeading = 212.34, 
		objCoords = vector3(1857.56, 3688.64, 29.99)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1225150018, 
		objHeading = 30.0, 
		objCoords = vector3(1839.95, 3691.93, 38.38)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2063446532, 
		objHeading = 28.79, 
		objCoords = vector3(1851.75, 3688.66, 38.39)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2063446532, 
		objHeading = 29.56, 
		objCoords = vector3(1850.39, 3691.0, 38.39)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2063446532, 
		objHeading = 30.0, 
		objCoords = vector3(1857.59, 3692.03, 38.39)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2063446532, 
		objHeading = 30.0, 
		objCoords = vector3(1856.24, 3694.38, 38.39)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		slides = true,
		garage = true,
		fixText = false,
		maxDistance = 5.0,
		objHash = -768779561, 
		objHeading = 120.03, 
		objCoords = vector3(1868.85, 3686.66, 32.83)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -712085785, 
		objHeading = 299.83, 
		objCoords = vector3(1849.52, 3682.92, 34.38)
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -712085785, 
		objHeading = 209.75, 
		objCoords = vector3(1848.15, 3689.04, 34.39)
	},

	-- US Marshal
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,

		doors = {
			{objHash = -1421582160, objHeading = 239.8, objCoords = vector3(-2343.53, 3265.37, 32.96)},
			{objHash = 1248599813, objHeading = 60.28, objCoords = vector3(-2342.23, 3267.62, 32.96)},
		}
	},
	{
		authorizedJobs = { ['police']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -1207991715, 
		objHeading = 148.85, 
		objCoords = vector3(-2353.75, 3252.64, 32.96)
	},

	-- DOJ

	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,

		doors = {
			{objHash = 2143297558, objHeading = 209.95, objCoords = vector3(-546.54, -203.92, 38.6)},
			{objHash = 2143297558, objHeading = 111.0, objCoords = vector3(-544.54, -202.76, 38.6)},
		}
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,

		doors = {
			{objHash = -1847344035, objHeading = 210.0, objCoords = vector3(-516.4, -209.55, 38.84)},
			{objHash = -1847344035, objHeading = 300.0, objCoords = vector3(-515.34, -211.37, 38.84)},
		}
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -2030220382, objHeading = 212.07, objCoords = vector3(-512.59, -205.88, 38.43)},
			{objHash = -2030220382, objHeading = 30.23, objCoords = vector3(-510.56, -204.71, 38.43)},
		}
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -1847344035, objHeading = 300.21, objCoords = vector3(-555.88, -229.59, 38.85)},
			{objHash = -1847344035, objHeading = 120.02, objCoords = vector3(-556.94, -227.77, 38.85)},
		}
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -2030220382, objHeading = 210.05, objCoords = vector3(-570.83, -218.76, 38.43)},
			{objHash = -2030220382, objHeading = 30.2, objCoords = vector3(-568.81, -217.58, 38.43)},
		}
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -1441580718, objHeading = 31.29, objCoords = vector3(-533.06, -166.66, 38.77)},
			{objHash = -1441580718, objHeading = 209.8, objCoords = vector3(-534.9, -167.72, 38.77)},
		}
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 300.0, 
		objCoords = vector3(-553.22, -207.43, 47.74)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 300.08, 
		objCoords = vector3(-538.17, -198.69, 47.74)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 176.05, 
		objCoords = vector3(-560.33, -187.39, 38.32)
	},

	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 62.09, 
		objCoords = vector3(-552.0, -182.57, 38.32)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 27.88, 
		objCoords = vector3(-519.79, -180.77, 38.43)
	},




	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 210.12, 
		objCoords = vector3(-528.09, -185.57, 38.43)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 121.0, 
		objCoords = vector3(-550.71, -181.33, 47.74)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 121.0, 
		objCoords = vector3(-562.05, -187.89, 47.74)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 300.23, 
		objCoords = vector3(-526.53, -191.32, 38.43)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 300.24, 
		objCoords = vector3(-529.67, -184.64, 38.31)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 299.57, 
		objCoords = vector3(-527.45, -179.64, 38.3)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 300.1, 
		objCoords = vector3(-561.57, -208.38, 38.31)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 300.14, 
		objCoords = vector3(-563.93, -204.27, 42.93)
	},
	{
		authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['fbi']=0 },
		locked = true,
		maxDistance = 2.0,
		objHash = -2030220382, 
		objHeading = 300.88, 
		objCoords = vector3(-535.59, -187.89, 42.93)
	},
	-- Bahama
	{
		authorizedJobs = { ['bahama']=0, ['pasaoglu']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -131296141, objHeading = 33.23, objCoords = vector3(-1387.03, -586.61, 30.5)},
			{objHash = -131296141, objHeading = 213.22, objCoords = vector3(-1389.21, -588.04, 30.49)},
		}
	},
	{
		authorizedJobs = { ['bahama']=0, ['pasaoglu']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -131296141, objHeading = 32.11, objCoords = vector3(-1393.74, -595.02, 30.47)},
			{objHash = -131296141, objHeading = 213.61, objCoords = vector3(-1395.92, -596.44, 30.47)},
		}
	},
	{
		authorizedJobs = { ['bahama']=0, ['pasaoglu']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -131296141, objHeading = 131.89, objCoords = vector3(-1392.54, -614.02, 30.97)},
			{objHash = -131296141, objHeading = 100.88, objCoords = vector3(-1394.67, -615.42, 30.97)},
		}
	},
	{
		authorizedJobs = { ['bahama']=0, ['pasaoglu']=0 },
		locked = true,
		maxDistance = 2.0,
		doors = {
			{objHash = -131296141, objHeading = 122.24, objCoords = vector3(-1393.51, -591.16, 30.47)},
			{objHash = -131296141, objHeading = 303.17, objCoords = vector3(-1392.09, -593.34, 30.47)},
		}
	},
}

-- gabz_mrpd Evidence
table.insert(Config.DoorList, {
	maxDistance = 2.5,
	locked = true,
	lockpick = false,
	audioRemote = false,
	slides = false,
	fixText = false,		
	doors = {
		{objHash = -96679321, objHeading = 270.00003051758, objCoords = vector3(479.7534, -988.6204, 30.82319)},
		{objHash = -1406685646, objHeading = 270.00003051758, objCoords = vector3(479.7534, -986.2151, 30.82319)}
 },
	authorizedJobs = { ['police']=0 },		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- gabz_mrpd OUT GARAGE DOOR
table.insert(Config.DoorList, {
	fixText = false,
	maxDistance = 7.0,
	doors = {
		{objHash = -1635161509, objHeading = 270.01773071289, objCoords = vector3(410.0258, -1024.22, 29.2202)},
		{objHash = -1868050792, objHeading = 270.0, objCoords = vector3(410.0258, -1024.226, 29.22022)}
 },
	authorizedJobs = { ['police']=0 },
	audioRemote = true,
	locked = true,
	slides = true,
	garage = true,
})

-- Prison Gate 1
table.insert(Config.DoorList, {
	objHeading = 90.000305175781,
	locked = true,
	authorizedJobs = { ['police']=0, ['police']=0 },
	maxDistance = 6.0,
	fixText = true,
	garage = false,
	lockpick = false,
	audioRemote = false,
	objCoords = vector3(1844.998, 2604.812, 44.63978),
	slides = true,
	objHash = 741314661,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	objHeading = 325.0,
	locked = true,
	authorizedJobs = { ['baron']=0 },
	maxDistance = 6.0,
	fixText = true,
	garage = false,
	lockpick = false,
	audioRemote = false,
	objCoords = vector3(-510.57, 4945.03, 146.39),
	slides = true,
	objHash = 741314661,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})


-- Prison Gate 2 
table.insert(Config.DoorList, {
	objCoords = vector3(1818.543, 2604.812, 44.611),
	authorizedJobs = { ['police']=0, ['police']=0 },
	slides = true,
	audioRemote = false,
	lockpick = false,
	objHash = 741314661,
	locked = true,
	objHeading = 90.0,
	fixText = true,
	maxDistance = 6.0,
	garage = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Prison visitor halway steel doors 1
table.insert(Config.DoorList, {
	objHeading = 179.99987792969,
	garage = false,
	locked = true,
	authorizedJobs = { ['police']=0, ['police']=0 },
	lockpick = false,
	audioRemote = false,
	objHash = -1156020871,
	fixText = true,
	maxDistance = 2.0,
	slides = false,
	objCoords = vector3(1797.761, 2596.565, 46.38731),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Prison visitor halway steel doors 2
table.insert(Config.DoorList, {
	slides = false,
	authorizedJobs = { ['police']=0, ['police']=0 },
	maxDistance = 2.0,
	lockpick = false,
	objHash = -1156020871,
	audioRemote = false,
	locked = true,
	objHeading = 179.99987792969,
	objCoords = vector3(1798.09, 2591.687, 46.41784),
	fixText = true,
	garage = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Prison visitor slide steel doors 1
table.insert(Config.DoorList, {
	locked = true,
	slides = true,
	objHash = -1612152164,
	maxDistance = 2.0,
	fixText = false,
	audioRemote = false,
	authorizedJobs = { ['police']=0, ['police']=0 },
	objCoords = vector3(1831.514, 2594.452, 44.95518),
	lockpick = false,
	objHeading = 90.080513000488,
	garage = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Prison visitor lobby slide steel doors 
table.insert(Config.DoorList, {
	locked = true,
	slides = true,
	objHash = -1612152164,
	maxDistance = 2.0,
	fixText = false,
	audioRemote = false,
	authorizedJobs = { ['police']=0, ['police']=0 },
	objCoords = vector3(1836.558, 2594.45, 44.95518),
	lockpick = false,
	objHeading = 90.080513000488,
	garage = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Prison door
table.insert(Config.DoorList, {
	objHeading = 179.95936584473,
	garage = false,
	maxDistance = 2.0,
	fixText = true,
	lockpick = false,
	authorizedJobs = { ['police']=0, ['police']=0 },
	slides = false,
	audioRemote = false,
	locked = true,
	objCoords = vector3(1786.369, 2600.218, 45.99691),
	objHash = -1033001619,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Prison door
table.insert(Config.DoorList, {
	objHeading = 359.95935058594,
	objHash = -688867873,
	objCoords = vector3(1780.898, 2597.126, 45.83871),
	maxDistance = 2.0,
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0, ['police']=0 },
	audioRemote = false,
	fixText = false,
	locked = true,
	garage = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Prison door
table.insert(Config.DoorList, {
	objHeading = 359.95935058594,
	objHash = -688867873,
	objCoords = vector3(1777.96, 2597.123, 45.83838),
	maxDistance = 2.0,
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0, ['police']=0 },
	audioRemote = false,
	fixText = false,
	locked = true,
	garage = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Prison door
table.insert(Config.DoorList, {
	objHeading = 359.95935058594,
	objHash = -688867873,
	objCoords = vector3(1775.008, 2597.116, 45.83894),
	maxDistance = 2.0,
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0, ['police']=0 },
	audioRemote = false,
	fixText = false,
	locked = true,
	garage = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Prison door
table.insert(Config.DoorList, {
	objHeading = 269.95935058594,
	objHash = -688867873,
	objCoords = vector3(1772.604, 2597.686, 45.8366),
	maxDistance = 2.0,
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0, ['police']=0 },
	audioRemote = false,
	fixText = false,
	locked = true,
	garage = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Prison door
table.insert(Config.DoorList, {
	objHeading = 359.95935058594,
	objHash = -1033001619,
	objCoords = vector3(1770.347, 2566.62, 45.876),
	maxDistance = 2.0,
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0, ['police']=0 },
	audioRemote = false,
	fixText = true,
	locked = true,
	garage = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- LSSD CELL 1
table.insert(Config.DoorList, {
	objHash = 631614199,
	maxDistance = 2.0,
	garage = false,
	fixText = false,
	slides = false,
	lockpick = false,
	objHeading = 315.51544189453,
	objCoords = vector3(-432.1754, 5992.122, 31.87312),
	audioRemote = false,
	locked = true,
	authorizedJobs = { ['police']=0 },		
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.35},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7}
})

-- LSSD CELL 2
table.insert(Config.DoorList, {
	objHash = 631614199,
	maxDistance = 2.0,
	garage = false,
	fixText = false,
	slides = false,
	lockpick = false,
	objHeading = 315.51544189453,
	objCoords = vector3(-428.0646, 5996.672, 31.87312),
	audioRemote = false,
	locked = true,
	authorizedJobs = { ['police']=0 },		
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.35},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7}
})

-- LSSD CELL 3
table.insert(Config.DoorList, {
	objHash = 631614199,
	maxDistance = 2.0,
	garage = false,
	fixText = false,
	slides = false,
	lockpick = false,
	objHeading = 315.51544189453,
	objCoords = vector3(-431.1921, 5999.742, 31.87312),
	audioRemote = false,
	locked = true,
	authorizedJobs = { ['police']=0 },		
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.35},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7}
})

-- LSSD ARMORY
table.insert(Config.DoorList, {
	garage = false,
	lockpick = false,
	fixText = true,
	audioRemote = false,
	objHeading = 314.74157714844,
	authorizedJobs = { ['police']=0 },
	maxDistance = 2.0,
	locked = true,
	objHash = -1011692606,
	slides = false,
	objCoords = vector3(-437.6144, 5992.819, 31.93606),		
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.35},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7}
})

-- LSSD BACK DOOR 1
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
	objHeading = 134.83694458008,
	garage = false,
	slides = false,
	objCoords = vector3(-447.2263, 6002.329, 31.83943),
	audioRemote = false,
	objHash = 452874391,
	fixText = false,
	lockpick = false,
	locked = true,
	maxDistance = 2.0,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- LSSD BACK DOOR 2
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
	objHeading = 315.33602905273,
	garage = false,
	slides = false,
	objCoords = vector3(-450.9787, 6006.075, 31.99417),
	audioRemote = false,
	objHash = 452874391,
	fixText = false,
	lockpick = false,
	locked = true,
	maxDistance = 2.0,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})



		
		



table.insert(Config.DoorList, {
	fixText = true,
	garage = false,
	objCoords = vector3(1120.36, -646.36, 31.83744),
	maxDistance = 2.0,
	locked = true,
	slides = false,
	audioRemote = false,
	authorizedJobs = { ['unemployed']=0 },
	objHeading = 281.35,
	objHash = -869148156,
	lockpick = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})


-- LSSD BLUE DOOR
table.insert(Config.DoorList, {
	fixText = true,
	garage = false,
	objCoords = vector3(-454.536, 6011.258, 31.86982),
	maxDistance = 2.0,
	locked = true,
	slides = false,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	objHeading = 10.008575439453,
	objHash = -519068795,
	lockpick = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- LSSD DOUBLE DOOR 1
table.insert(Config.DoorList, {
	doors = {
		{objHash = 964838196, objHeading = 225.00004577637, objCoords = vector3(-442.8215, 6010.931, 31.86633)},
		{objHash = 964838196, objHeading = 45.000091552734, objCoords = vector3(-440.9807, 6012.771, 31.86633)}
 },
	maxDistance = 2.5,
	lockpick = false,
	slides = false,
	audioRemote = false,
	authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
	locked = true,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- LSSD DOUBLE DOOR 2
table.insert(Config.DoorList, {
	doors = {
		{objHash = -681066206, objHeading = 135.00007629395, objCoords = vector3(-449.55, 6008.558, 31.80887)},
		{objHash = 245182344, objHeading = 315.00006103516, objCoords = vector3(-447.7092, 6006.717, 31.80887)}
 },
	maxDistance = 2.5,
	lockpick = false,
	slides = false,
	audioRemote = false,
	authorizedJobs = { ['police']=0, ['state']=0, ['sheriff']=0, ['offpolice']=0 },
	locked = true,
	fixText = true,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})



--- unicorn

-- table.insert(Config.DoorList, {
-- 	authorizedJobs = { ['unicorn']=0 },
-- 	objCoords = vector3(127.95, -1298.506, 29.41962),
-- 	objHeading = 29.999988555908,
-- 	objHash = -1116041313, -- prop_strip_door_01
-- 	maxDistance = 2.0,
-- 	garage = false,
-- 	audioRemote = false,
-- 	lockpick = false,
-- 	slides = false,
-- 	locked = true,		
-- 	fixText = true,
-- 	-- oldMethod = true,
-- 	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
-- 	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
-- 	-- autoLock = 1000
-- })

-- DJ access

-- table.insert(Config.DoorList, {
-- 	authorizedJobs = { ['unicorn']=0 },
-- 	objCoords = vector3(355.56, 298.86, 104.87),
-- 	objHeading = 254.71,
-- 	objHash = -1513729198, -- ba_prop_door_club_glam_generic
-- 	maxDistance = 2.0,
-- 	garage = false,
-- 	audioRemote = false,
-- 	lockpick = false,
-- 	slides = false,
-- 	locked = true,		
-- 	fixText = true,
-- 	-- oldMethod = true,
-- 	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
-- 	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
-- 	-- autoLock = 1000
-- })


--UNİCORN
table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(127.99, -1298.56, 29.42),
	objHeading = 29.96,
	objHash = 401003935, -- ba_prop_door_club_glam_generic
	maxDistance = 2.0,
	garage = false,
	audioRemote = false,
	lockpick = false,
	slides = false,
	locked = true,		
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Premium Lounge
table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(116.81, -1305.31, 29.49),
	objHash = 488457389, -- ba_prop_door_club_edgy_generic
	objHeading = 300.0,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	lockpick = false,
	slides = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(88.85, -1284.09, 21.27),
	objHash = 401003935, -- ba_prop_door_club_edgy_generic
	objHeading = 210.16,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	lockpick = false,
	slides = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(95.02, -1285.57, 29.46),
	objHeading = 29.96,
	objHash = 401003935, -- ba_prop_door_club_glam_generic
	maxDistance = 2.0,
	garage = false,
	audioRemote = false,
	lockpick = false,
	slides = false,
	locked = true,		
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Boss door (behind the scene)
table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(120.36, -1294.5, 21.29),
	objHash = 401003935, -- ba_prop_door_club_edgy_generic
	objHeading = 29.82,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	slides = false,
	lockpick = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Entry 2 (boss access)
table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(108.6, -1272.71, 21.27),
	objHash = 401003935, -- ba_prop_door_club_glam_generic
	objHeading = 29.91,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	slides = false,
	lockpick = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(145.19, -1320.4, -84.1),
	objHash = 634417522, -- ba_prop_door_club_glam_generic
	objHeading = 181.11,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	slides = false,
	lockpick = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(130.82, -1295.11, -84.1),
	objHash = 634417522, -- ba_prop_door_club_glam_generic
	objHeading = 181.11,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	slides = false,
	lockpick = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(117.49, -1320.94, -84.1),
	objHash = 634417522, -- ba_prop_door_club_glam_generic
	objHeading = 181.11,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	slides = false,
	lockpick = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(118.23, -1298.93, -84.09),
	objHash = 272844368, -- ba_prop_door_club_glam_generic
	objHeading = 271.11,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	slides = false,
	lockpick = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(118.45, -1307.48, -84.09),
	objHash = 272844368, -- ba_prop_door_club_glam_generic
	objHeading = 271.11,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	slides = false,
	lockpick = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(118.61, -1317.42, -84.1),
	objHash = 1474478153, -- ba_prop_door_club_glam_generic
	objHeading = 91.02,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	slides = false,
	lockpick = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(114.85, -1311.83, -84.1),
	objHash = 272844368, -- ba_prop_door_club_glam_generic
	objHeading = 271.33,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	slides = false,
	lockpick = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(114.66, -1304.9, -84.1),
	objHash = 272844368, -- ba_prop_door_club_glam_generic
	objHeading = 90.85,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	slides = false,
	lockpick = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(142.37, -1306.24, -84.1),
	objHash = 272844368, -- ba_prop_door_club_glam_generic
	objHeading = 91.11,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	slides = false,
	lockpick = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['unicorn']=0 },
	objCoords = vector3(142.48, -1311.29, -84.1),
	objHash = 272844368, -- ba_prop_door_club_glam_generic
	objHeading = 271.11,
	maxDistance = 2.0,		
	garage = false,
	audioRemote = false,
	slides = false,
	lockpick = false,
	locked = true,
	fixText = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})


------ arman
table.insert(Config.DoorList, {
	authorizedJobs = { ['arman']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -626684119, objHeading = 154.42, objCoords = vector3(2521.03, 4106.85, 38.73)}, -- gabz_pillbox_doubledoor_r
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['arman']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -626684119, objHeading = 334.26, objCoords = vector3(2507.11, 4094.98, 38.74)}, -- gabz_pillbox_doubledoor_r
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})


----- ambulance

 --- VİCEROY HOSPİTAL
table.insert(Config.DoorList, {
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -434783486, objHeading = 319.88, objCoords = vector3(-816.75, -1222.48, 7.49)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 319.9, objCoords = vector3(-814.78, -1224.14, 7.49)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -434783486, objHeading = 319.88, objCoords = vector3(-799.9, -1220.15, 7.49)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 319.9, objCoords = vector3(-797.78, -1221.14, 7.49)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	objHeading = 320.08,
	lockpick = true,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(-808.64, -1212.82, 7.49),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	objHeading = 320.08,
	lockpick = true,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = true,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(-784.64, -1232.82, 7.49),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	objHeading = 320.08,
	lockpick = true,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = true,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(-781.64, -1235.82, 7.49),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	objHeading = 320.08,
	lockpick = true,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = true,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(-776.64, -1239.82, 7.49),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	objHeading = 320.08,
	lockpick = true,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = true,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(-784.64, -1239.82, 7.49),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	objHeading = 229.08,
	lockpick = true,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = true,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(-811.52, -1239.32, 7.49),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	objHeading = 140.08,
	lockpick = true,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = true,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(-816.39, -1239.39, 7.49),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -434783486, objHeading = 319.88, objCoords = vector3(-804.66, -1216.15, 7.49)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 319.9, objCoords = vector3(-802.69, -1217.81, 7.49)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -434783486, objHeading = 140.88, objCoords = vector3(-801.66, -1225.15, 7.49)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 140.9, objCoords = vector3(-803.27, -1224.81, 7.49)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -434783486, objHeading = 320.88, objCoords = vector3(-795.5, -1223.15, 7.49)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 320.9, objCoords = vector3(-793.27, -1225.81, 7.49)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -434783486, objHeading = 229.88, objCoords = vector3(-793.5, -1227.15, 7.49)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 229.9, objCoords = vector3(-794.27, -1229.81, 7.49)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -434783486, objHeading = 320.88, objCoords = vector3(-799.5, -1237.15, 7.49)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 320.9, objCoords = vector3(-797.27, -1238.81, 7.49)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

table.insert(Config.DoorList, {
	authorizedJobs = { ['ambulance']=0 },
	locked = true,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -434783486, objHeading = 229.88, objCoords = vector3(-796.5, -1241.15, 7.49)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 229.9, objCoords = vector3(-798.49, -1243.81, 7.49)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})


-- ## GABZ - PILLBOX V2
-- ## COORDINATES: 286.562, -570.565, 43.168


-- Reception (top) - Main entry
table.insert(Config.DoorList, {
	objHeading = 249.98275756836,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(313.48, -595.4584, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Reception (top) - Staff only
table.insert(Config.DoorList, {
	objHeading = 160.00003051758,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(309.1338, -597.7514, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward A - Laboratory
table.insert(Config.DoorList, {
	objHeading = 340.00003051758,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(307.1182, -569.569, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward A - Surgery 1
table.insert(Config.DoorList, {
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -434783486, objHeading = 340.00003051758, objCoords = vector3(312.0052, -571.3412, 43.43392)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 340.00003051758, objCoords = vector3(314.4242, -572.2216, 43.43392)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward A - Surgery 2
table.insert(Config.DoorList, {
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -434783486, objHeading = 340.00003051758, objCoords = vector3(317.8426, -573.4658, 43.43392)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 340.00003051758, objCoords = vector3(320.2616, -574.3464, 43.43392)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward A - Surgery 3
table.insert(Config.DoorList, {
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -434783486, objHeading = 340.00003051758, objCoords = vector3(323.2376, -575.4294, 43.43392)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 340.00003051758, objCoords = vector3(325.6566, -576.31, 43.43392)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward A - Intense care (usually respawn room)
table.insert(Config.DoorList, {
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -434783486, objHeading = 160.00003051758, objCoords = vector3(318.4846, -579.2282, 43.43392)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 160.00003051758, objCoords = vector3(316.0658, -578.3478, 43.43392)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

---------------------------------------------------------------------------------------------------

-- Ward B - MRI
table.insert(Config.DoorList, {
	objHeading = 340.00003051758,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(336.1628, -580.1404, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward B - Diagnostics
table.insert(Config.DoorList, {
	objHeading = 340.00003051758,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(340.7818, -581.8214, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward B - X-Ray
table.insert(Config.DoorList, {
	objHeading = 340.00003051758,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(346.774, -584.0024, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward B - Director office
table.insert(Config.DoorList, {
	objHeading = 340.00003051758,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(336.8664, -592.5788, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward C - Private room 369
table.insert(Config.DoorList, {
	objHeading = 249.98275756836,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(357.4908, -579.6106, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward C - Private room 370
table.insert(Config.DoorList, {
	objHeading = 249.98275756836,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(356.1252, -583.3624, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward C - Patient room 371
table.insert(Config.DoorList, {
	objHeading = 340.00003051758,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(360.5034, -588.9996, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward C - Dr. office 372
table.insert(Config.DoorList, {
	objHeading = 340.00003051758,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(358.7266, -593.8814, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward C - Dr. office 373
table.insert(Config.DoorList, {
	objHeading = 249.98275756836,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(352.1996, -594.1478, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward C - Private room 374
table.insert(Config.DoorList, {
	objHeading = 249.98275756836,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(350.834, -597.8998, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ward C - Treatment
table.insert(Config.DoorList, {
	objHeading = 70.01732635498,
	lockpick = false,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	authorizedJobs = { ['ambulance']=0 },
	locked = false,
	garage = false,
	maxDistance = 2.0,
	audioRemote = false,
	fixText = true,
	objCoords = vector3(346.8854, -593.6, 43.43392),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- DOWNSTAIRS -------------------------------------------------------------------------------------



-- Reception
table.insert(Config.DoorList, {
	lockpick = false,
	locked = false,
	maxDistance = 2.0,
	slides = false,
	objHash = 854291622, -- gabz_pillbox_singledoor
	garage = false,
	objHeading = 250.00610351562,
	authorizedJobs = { ['ambulance']=0 },
	audioRemote = false,
	fixText = true,
	objCoords = vector3(348.5466, -585.1584, 28.9471),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ambulance garage - Wooden double door from hallway
table.insert(Config.DoorList, {
	doors = {
		{objHash = -434783486, objHeading = 70.006050109864, objCoords = vector3(338.4466, -590.053, 28.9471)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1700911976, objHeading = 70.006050109864, objCoords = vector3(339.3266, -587.6346, 28.9471)} -- gabz_pillbox_doubledoor_l
 },
	lockpick = false,
	locked = false,
	maxDistance = 2.5,
	slides = false,
	audioRemote = false,
	authorizedJobs = { ['ambulance']=0 },		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ambulance garage - Elevator right (from garage)
table.insert(Config.DoorList, {
	doors = {
		{objHash = 1674289593, objHeading = 70.006050109864, objCoords = vector3(340.7712, -583.942, 27.79682)}, -- gabz_pillbox_elevdoor_l
		{objHash = -1048421071, objHeading = 70.006050109864, objCoords = vector3(340.1254, -585.717, 27.79682)} -- gabz_pillbox_elevdoor_l
 	},
	lockpick = false,
	locked = false,
	maxDistance = 2.0,
	slides = true,
	audioRemote = false,
	authorizedJobs = { ['ambulance']=0 },	
	textCoords = vector3(340.366,-584.852,29.0),
	setText = true,	
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Ambulance garage - Elevator left (from garage)
table.insert(Config.DoorList, {
	doors = {
		{objHash = 1674289593, objHeading = 70.006050109864, objCoords = vector3(342.1202, -580.2346, 27.79682)}, -- gabz_pillbox_elevdoor_l
		{objHash = -1048421071, objHeading = 70.006050109864, objCoords = vector3(341.4744, -582.0096, 27.79682)} -- gabz_pillbox_elevdoor_l
	},
	lockpick = false,
	locked = false,
	maxDistance = 2.0,
	slides = true,
	audioRemote = false,
	authorizedJobs = { ['ambulance']=0 },	
	textCoords = vector3(341.906,-581.182,29.0),
	setText = true,	
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Garage - White garage door from outside
table.insert(Config.DoorList, {
	lockpick = false,
	locked = false,
	maxDistance = 6.0,
	slides = 6.0,
	objHash = -820650556, -- gabz_pillbox_dlc_gate
	garage = true,
	objHeading = 160.00607299804,
	authorizedJobs = { ['ambulance']=0 },
	audioRemote = false,
	fixText = true,
	objCoords = vector3(337.2776, -564.432, 29.7753),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Garage - White right garage door from outside
table.insert(Config.DoorList, {
	lockpick = false,
	locked = false,
	maxDistance = 6.0,
	slides = 6.0,
	objHash = -820650556, -- gabz_pillbox_dlc_gate
	garage = true,
	objHeading = 160.00605773926,
	authorizedJobs = { ['ambulance']=0 },
	audioRemote = false,
	fixText = true,
	objCoords = vector3(330.135, -561.8332, 29.7753),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Garage - Double door besides garage doors
table.insert(Config.DoorList, {
	doors = {
		{objHash = -1421582160, objHeading = 25.005989074708, objCoords = vector3(321.0148, -559.9128, 28.94724)}, -- v_ilev_ct_doorr
		{objHash = 1248599813, objHeading = 205.0061340332, objCoords = vector3(318.6656, -561.0086, 28.94724)} -- v_ilev_ct_doorl
 },
	lockpick = false,
	locked = false,
	maxDistance = 2.5,
	slides = false,
	audioRemote = false,
	authorizedJobs = { ['ambulance']=0 },		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- entrance door left
table.insert(Config.DoorList, {
	objHeading = 32.999996185303,
	maxDistance = 2.0,
	objHash = -224738884,
	audioRemote = false,
	objCoords = vector3(-1387.036, -586.6933, 30.44564),
	lockpick = false,
	locked = true,
	slides = false,
	authorizedJobs = { ['bahama']=0, ['pasaoglu']=0 },
	garage = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- entrance door right
table.insert(Config.DoorList, {
	objHeading = 213.00003051758,
	maxDistance = 2.0,
	objHash = 666905606,
	audioRemote = false,
	objCoords = vector3(-1389.137, -588.0577, 30.44564),
	lockpick = false,
	locked = true,
	slides = false,
	authorizedJobs = { ['bahama']=0, ['pasaoglu']=0 },
	garage = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- reception to mainroom right
table.insert(Config.DoorList, {
	objHeading = 122.99997711182,
	maxDistance = 2.0,
	objHash = 134859901,
	audioRemote = false,
	objCoords = vector3(-1391.869, -592.616, 30.44565),
	lockpick = false,
	locked = true,
	slides = false,
	authorizedJobs = { ['bahama']=0, ['pasaoglu']=0 },
	garage = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- reception to mainroom left
table.insert(Config.DoorList, {
	objHeading = 303.00003051758,
	maxDistance = 2.0,
	objHash = 134859901,
	audioRemote = false,
	objCoords = vector3(-1390.449, -594.8032, 30.44565),
	lockpick = false,
	locked = true,
	slides = false,
	authorizedJobs = { ['bahama']=0, ['pasaoglu']=0 },
	garage = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- toilet
table.insert(Config.DoorList, {
	objHeading = 122.99997711182,
	maxDistance = 2.0,
	objHash = -1266440846,
	audioRemote = false,
	objCoords = vector3(-1391.491, -601.4703, 30.44565),
	lockpick = false,
	locked = true,
	slides = false,
	authorizedJobs = { ['bahama']=0, ['pasaoglu']=0 },
	garage = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- mainroom to office
table.insert(Config.DoorList, {
	objHeading = 122.99997711182,
	maxDistance = 2.0,
	objHash = -2102541881,
	audioRemote = false,
	objCoords = vector3(-1378.586, -621.3177, 30.44565),
	lockpick = false,
	locked = true,
	slides = false,
	authorizedJobs = { ['bahama']=0, ['pasaoglu']=0 },
	garage = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- mainroom to makeup
table.insert(Config.DoorList, {
	objHeading = 32.999996185303,
	maxDistance = 2.0,
	objHash = -2102541881,
	audioRemote = false,
	objCoords = vector3(-1377.678, -624.8817, 30.44565),
	lockpick = false,
	locked = true,
	slides = false,
	authorizedJobs = { ['bahama']=0, ['pasaoglu']=0 },
	garage = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- office to makeup
table.insert(Config.DoorList, {
	objHeading = 303.00003051758,
	maxDistance = 2.0,
	objHash = 134859901,
	audioRemote = false,
	objCoords = vector3(-1373.76, -628.7487, 30.44565),
	lockpick = false,
	locked = true,
	slides = false,
	authorizedJobs = { ['bahama']=0, ['pasaoglu']=0 },
	garage = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})










---- PALETO PD


table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	locked = true,
	lockpick = false,
	slides = false,
	maxDistance = 2.5,
	audioRemote = false,
	doors = {
		{objHash = -1215222675, objHeading = 70.07, objCoords = vector3(637.18, 0.88, 82.94)}, -- gabz_pillbox_doubledoor_r
		{objHash = -1215222675, objHeading = 319.9, objCoords = vector3(638.07, 3.32, 82.94)} -- gabz_pillbox_doubledoor_l
 	},		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})


table.insert(Config.DoorList, {
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0 },
	doors = {
		{objHash = 965382714, objHeading = 314.99981689453, objCoords = vector3(-438.5865, 6014.362, 32.28851)}, -- gabz_paletopd_doors06
		{objHash = 733214349, objHeading = 134.99996948242, objCoords = vector3(-437.1717, 6012.947, 32.28851)} -- gabz_paletopd_doors05
	},
	maxDistance = 2.5,
	locked = true,
	audioRemote = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- back entrance
table.insert(Config.DoorList, {
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0 },
	doors = {
		{objHash = 965382714, objHeading = 134.99992370605, objCoords = vector3(-453.4868, 5996.637, 32.28851)}, -- gabz_paletopd_doors06
		{objHash = 733214349, objHeading = 314.99981689453, objCoords = vector3(-454.9017, 5998.052, 32.28851)} -- gabz_paletopd_doors05
	},
	maxDistance = 2.5,
	locked = true,
	audioRemote = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- main floor - reception
table.insert(Config.DoorList, {
	objHeading = 224.99992370605,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = true,
	slides = false,
	objHash = 1362051455, -- gabz_paletopd_doors01
	maxDistance = 2.0,
	garage = false,
	objCoords = vector3(-443.96, 6017.162, 32.28851),
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- main floor - hallway
table.insert(Config.DoorList, {
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0 },
	doors = {
		{objHash = 1857649811, objHeading = 314.99981689453, objCoords = vector3(-448.0713, 6004.868, 32.28851)}, -- gabz_paletopd_doors02
		{objHash = 1362051455, objHeading = 134.99996948242, objCoords = vector3(-446.6564, 6003.453, 32.28851)} -- gabz_paletopd_doors01
 },
	maxDistance = 2.5,
	locked = true,
	audioRemote = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- main floor - staircase access
table.insert(Config.DoorList, {
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0 },
	doors = {
		{objHash = 1857649811, objHeading = 224.99992370605, objCoords = vector3(-450.0098, 6004.835, 32.28851)}, -- gabz_paletopd_doors02
		{objHash = 1362051455, objHeading = 44.999935150146, objCoords = vector3(-451.4247, 6003.42, 32.28851)} -- gabz_paletopd_doors01
 },
	maxDistance = 2.5,
	locked = true,
	audioRemote = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- upper floor - staircase access
table.insert(Config.DoorList, {
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0 },
	doors = {
		{objHash = 1362051455, objHeading = 44.999923706055, objCoords = vector3(-451.4247, 6003.42, 36.99582)}, -- gabz_paletopd_doors01
		{objHash = 1857649811, objHeading = 224.99992370605, objCoords = vector3(-450.0098, 6004.835, 36.99582)} -- gabz_paletopd_doors02
 },
	maxDistance = 1.5,
	locked = true,
	audioRemote = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- upper floor - archive
table.insert(Config.DoorList, {
	objHeading = 134.99993896484,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = true,
	slides = false,
	objHash = 1362051455, -- gabz_paletopd_doors01
	maxDistance = 1.5,
	garage = false,
	objCoords = vector3(-449.6784, 5999.345, 36.99582),
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- upper floor - armory
table.insert(Config.DoorList, {
	objHeading = 44.999935150146,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = true,
	slides = false,
	objHash = 1362051455, -- gabz_paletopd_doors01
	maxDistance = 2.0,
	garage = false,
	objCoords = vector3(-447.4445, 6011.512, 36.99582),
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- upper floor - lockers
table.insert(Config.DoorList, {
	objHeading = 314.99984741211,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = true,
	slides = false,
	objHash = 1362051455, -- gabz_paletopd_doors01
	maxDistance = 2.0,
	garage = false,
	objCoords = vector3(-441.6726, 6009.144, 36.99582),
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- upper floor - office area left
table.insert(Config.DoorList, {
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0 },
	doors = {
		{objHash = 1127654798, objHeading = 224.99990844727, objCoords = vector3(-445.6457, 6002.511, 37.34019)}, -- gabz_paletopd_doors04
		{objHash = 899779172, objHeading = 224.99990844727, objCoords = vector3(-443.9523, 6004.205, 37.29659)} -- gabz_paletopd_doors03
 },
	maxDistance = 1.5,
	locked = true,
	audioRemote = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- upper floor - office area right
table.insert(Config.DoorList, {
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0 },
	doors = {
		{objHash = 1127654798, objHeading = 224.99992370605, objCoords = vector3(-448.6158, 5999.541, 37.34019)}, -- gabz_paletopd_doors04
		{objHash = 899779172, objHeading = 224.99990844727, objCoords = vector3(-446.9225, 6001.234, 37.29659)} -- gabz_paletopd_doors03
 },
	maxDistance = 1.5,
	locked = true,
	audioRemote = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- upper floor - captain office
table.insert(Config.DoorList, {
	objHeading = 314.99984741211,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = true,
	slides = false,
	objHash = 1362051455, -- gabz_paletopd_doors01
	maxDistance = 2.0,
	garage = false,
	objCoords = vector3(-437.1285, 6004.658, 36.99582),
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - staircase access
table.insert(Config.DoorList, {
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0 },
	doors = {
		{objHash = 1857649811, objHeading = 224.99992370605, objCoords = vector3(-450.0098, 6004.835, 27.58121)}, -- gabz_paletopd_doors02
		{objHash = 1362051455, objHeading = 44.999923706055, objCoords = vector3(-451.4247, 6003.42, 27.58121)} -- gabz_paletopd_doors01
 },
	maxDistance = 2.5,
	locked = true,
	audioRemote = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - mugshot
table.insert(Config.DoorList, {
	objHeading = 134.99996948242,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = true,
	slides = false,
	objHash = 1362051455, -- gabz_paletopd_doors01
	maxDistance = 1.5,
	garage = false,
	objCoords = vector3(-449.5088, 5999.468, 27.58121),
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - interrogation hallway
table.insert(Config.DoorList, {
	slides = false,
	lockpick = false,
	authorizedJobs = { ['police']=0 },
	doors = {
		{objHash = 1857649811, objHeading = 44.99987411499, objCoords = vector3(-447.9988, 5999.985, 27.58121)}, -- gabz_paletopd_doors02
		{objHash = 1362051455, objHeading = 224.99992370605, objCoords = vector3(-446.5839, 6001.4, 27.58121)} -- gabz_paletopd_doors01
 },
	maxDistance = 1.5,
	locked = true,
	audioRemote = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - interrogation right
table.insert(Config.DoorList, {
	objHeading = 314.99984741211,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = true,
	slides = false,
	objHash = 1362051455, -- gabz_paletopd_doors01
	maxDistance = 1.0,
	garage = false,
	objCoords = vector3(-445.3536, 5995.342, 27.58121),
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - observation right
table.insert(Config.DoorList, {
	objHeading = 134.99992370605,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = true,
	slides = false,
	objHash = 1362051455, -- gabz_paletopd_doors01
	maxDistance = 1.0,
	garage = false,
	objCoords = vector3(-446.4799, 5996.469, 27.58121),
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - observation left
table.insert(Config.DoorList, {
	objHeading = 134.99992370605,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = true,
	slides = false,
	objHash = 1362051455, -- gabz_paletopd_doors01
	maxDistance = 1.0,
	garage = false,
	objCoords = vector3(-443.0612, 5999.874, 27.58121),
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - interrogation left
table.insert(Config.DoorList, {
	objHeading = 314.99984741211,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = true,
	slides = false,
	objHash = 1362051455, -- gabz_paletopd_doors01
	maxDistance = 1.0,
	garage = false,
	objCoords = vector3(-441.9416, 5998.754, 27.58121),
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - cells area (1st gate)
table.insert(Config.DoorList, {
	objHeading = 314.99984741211,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = false,
	slides = false,
	objHash = -594854737, -- gabz_paletopd_cells_gate
	maxDistance = 2.0,
	garage = false,
	objCoords = vector3(-443.6405, 6006.973, 27.731),
	-- oldMethod = true,
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - cells area (2st gate)
table.insert(Config.DoorList, {
	objHeading = 44.999942779541,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = false,
	slides = false,
	objHash = -594854737, -- gabz_paletopd_cells_gate
	maxDistance = 2.0,
	garage = false,
	objCoords = vector3(-442.2433, 6012.62, 27.731),
	-- oldMethod = true,
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - cell 1 left
table.insert(Config.DoorList, {
	objHeading = 134.99992370605,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = false,
	slides = false,
	objHash = -594854737, -- gabz_paletopd_cells_gate
	maxDistance = 2.0,
	garage = false,
	objCoords = vector3(-445.9457, 6012.88, 27.731),
	-- oldMethod = true,
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - cell 2 left
table.insert(Config.DoorList, {
	objHeading = 134.99992370605,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = false,
	slides = false,
	objHash = -594854737, -- gabz_paletopd_cells_gate
	maxDistance = 2.0,
	garage = false,
	objCoords = vector3(-448.916, 6015.851, 27.731),
	-- oldMethod = true,
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - cell 1 right
table.insert(Config.DoorList, {
	objHeading = 134.99992370605,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = false,
	slides = false,
	objHash = -594854737, -- gabz_paletopd_cells_gate
	maxDistance = 2.0,
	garage = false,
	objCoords = vector3(-443.3901, 6015.436, 27.731),
	-- oldMethod = true,
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - cell 2 right
table.insert(Config.DoorList, {
	objHeading = 134.99992370605,
	lockpick = false,
	locked = true,
	audioRemote = false,
	authorizedJobs = { ['police']=0 },
	fixText = false,
	slides = false,
	objHash = -594854737, -- gabz_paletopd_cells_gate
	maxDistance = 2.0,
	garage = false,
	objCoords = vector3(-446.3604, 6018.407, 27.731),
	-- oldMethod = true,
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- paletopd_exterior - gatedoor
table.insert(Config.DoorList, {
	slides = false,
	objCoords = vector3(-449.6914, 6024.355, 32.15741),
	objHeading = 135.0,
	fixText = false,
	locked = true,
	authorizedJobs = { ['police']=0 },
	garage = false,
	maxDistance = 2.0,
	objHash = -1156020871,
	lockpick = false,
	audioRemote = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Paletopd bollard - "gabz_paletopd_bollards1"
table.insert(Config.DoorList, {
	objHeading = 44.84627532959,
	garage = false,
	fixText = false,
	maxDistance = 2.0,
	locked = true,
	lockpick = false,
	audioRemote = false,
	objHash = -470936668,
	slides = false,
	authorizedJobs = { ['police']=0 },
	objCoords = vector3(-453.5876, 6028.265, 30.35073),		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})






----- lamesa pd


-- Front left entrance - doorname: gabz_lamesapd_doors01_entrancea
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(827.9521, -1288.786, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = 277920071,
	maxDistance = 2.0,
	objHeading = 89.999977111816,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Front right entrance - doorname: gabz_lamesapd_doors01_entranceb
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(827.9521, -1291.387, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = -34368499,
	maxDistance = 2.0,
	objHeading = 269.99987792969,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Observation - doorname: gabz_lamesapd_doors03_observation
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(840.0884, -1280.999, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = -1011300766,
	maxDistance = 2.0,
	objHeading = 269.99996948242,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Interrogation - doorname: gabz_lamesapd_doors03_interogation
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(840.0861, -1281.824, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = -1189294593,
	maxDistance = 2.0,
	objHeading = 89.999977111816,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Left entrance meetingroom (left door) - doorname: gabz_lamesapd_doors01_meetinga
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(849.9325, -1287.346, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = -1983352576,
	maxDistance = 2.0,
	objHeading = 179.99984741211,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Left entrance meetingroom (right door) - doorname: gabz_lamesapd_doors01_meetingb
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(852.5331, -1287.346, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = 2076628221,
	maxDistance = 2.0,
	objHeading = 0.0,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Right entrance meetingroom (left door) - doorname: gabz_lamesapd_doors01_meetinga
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(856.5074, -1287.346, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = -1983352576,
	maxDistance = 2.0,
	objHeading = 179.99984741211,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Right entrance meetingroom (right door) - doorname: gabz_lamesapd_doors01_meetingb
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(859.1082, -1287.346, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = 2076628221,
	maxDistance = 2.0,
	objHeading = 0.0,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Archives - doorname: gabz_lamesapd_doors01_archives
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(858.865, -1291.385, 28.37111),
	authorizedJobs = { ['police']=0 },
	objHash = 539497004,
	maxDistance = 2.0,
	objHeading = 0.0,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Cpt.Office - doorname: gabz_lamesapd_doors01_office
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(851.9497, -1298.389, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = 1861900850,
	maxDistance = 2.0,
	objHeading = 89.999862670898,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Cell - doorname: gabz_lamesapd_doors01_cell
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(834.2814, -1295.986, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = 1162089799,
	maxDistance = 2.0,
	objHeading = 89.999977111816,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Lobby fence door - doorname: gabz_lamesapd_fancegate
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(835.9445, -1292.193, 27.78268),
	authorizedJobs = { ['police']=0 },
	objHash = -147896569,
	maxDistance = 2.0,
	objHeading = 270.00003051758,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Breakroom - doorname: gabz_lamesapd_doors01_breakroom
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(837.2611, -1309.514, 28.37111),
	authorizedJobs = { ['police']=0 },
	objHash = 1491736897,
	maxDistance = 2.0,
	objHeading = 269.99996948242,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Evidence - doorname: gabz_lamesapd_doors01_evidences
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(846.3696, -1310.04, 28.37111),
	authorizedJobs = { ['police']=0 },
	objHash = 272264766,
	maxDistance = 2.0,
	objHeading = 179.99995422363,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Lockers1 - doorname: gabz_lamesapd_doors02_lockers
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(854.7811, -1310.04, 28.37111),
	authorizedJobs = { ['police']=0 },
	objHash = -1213101062,
	maxDistance = 2.0,
	objHeading = 0.0,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Lockers2 - doorname: gabz_lamesapd_doors02_lockers
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(855.7422, -1314.608, 28.37111),
	authorizedJobs = { ['police']=0 },
	objHash = -1213101062,
	maxDistance = 2.0,
	objHeading = 269.99993896484,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Hallway to openspace (Left door) - doorname: gabz_lamesapd_doors02
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(856.5074, -1310.038, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = -375301406,
	maxDistance = 2.0,
	objHeading = 179.99984741211,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Hallway to openspace (Right door) - doorname: gabz_lamesapd_doors02
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(859.1082, -1310.038, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = -375301406,
	maxDistance = 2.0,
	objHeading = 0.0,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Backentrance to hallway - doorname: gabz_lamesapd_doors02_entranceb
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(859.0076, -1320.125, 28.37111),
	authorizedJobs = { ['police']=0 },
	objHash = -1339729155,
	maxDistance = 2.0,
	objHeading = 0.0,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Backentrance to breakroom - doorname: gabz_lamesapd_doors02_entrancea
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(829.6385, -1310.128, 28.37117),
	authorizedJobs = { ['police']=0 },
	objHash = -1246730733,
	maxDistance = 2.0,
	objHeading = 179.99989318848,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Parkinglot gate - doorname: gabz_lamesapd_cargate
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(816.9862, -1325.258, 25.09328),
	authorizedJobs = { ['police']=0 },
	objHash = -1372582968,
	maxDistance = 5.0,
	objHeading = 269.0,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})



--- DAVİS PD

-- ## GABZ - DAVIS POLICE DEPARTMENT
-- ## COORDINATES: 383.423,-1590.407,29.276

-- main entrance
table.insert(Config.DoorList, {
	doors = {
		{objHash = 1670919150, objHeading = 140.00004577637, objCoords = vector3(379.7842, -1592.606, 30.20128)}, -- gabz_davispd_maindoor_left
		{objHash = 618295057, objHeading = 140.00004577637, objCoords = vector3(381.776, -1594.277, 30.20128)} -- gabz_davispd_maindoor_right
 },
	authorizedJobs = { ['police']=0 },
	slides = false,
	locked = true,
	maxDistance = 2.5,
	audioRemote = false,
	lockpick = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- back entrance
table.insert(Config.DoorList, {
	doors = {
		{objHash = 1670919150, objHeading = 320.0, objCoords = vector3(371.512, -1615.871, 30.20128)}, -- gabz_davispd_maindoor_left
		{objHash = 618295057, objHeading = 320.0, objCoords = vector3(369.5202, -1614.2, 30.20128)} -- gabz_davispd_maindoor_right
 },
	authorizedJobs = { ['police']=0 },
	slides = false,
	locked = true,
	maxDistance = 2.5,
	audioRemote = false,
	lockpick = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- reception
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(382.8243, -1599.025, 30.14451),
	fixText = false,
	objHash = -425870000, -- gabz_davispd_singledoor_02
	objHeading = 320.0,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- captain office
table.insert(Config.DoorList, {
	doors = {
		{objHash = -425870000, objHeading = 50.000118255615, objCoords = vector3(363.1489, -1592.496, 31.14457)}, -- gabz_davispd_singledoor_02
		{objHash = -425870000, objHeading = 230.00004577637, objCoords = vector3(361.6097, -1594.33, 31.14457)} -- gabz_davispd_singledoor_02
 },
	authorizedJobs = { ['police']=0 },
	slides = false,
	locked = true,
	maxDistance = 2.5,
	audioRemote = false,
	lockpick = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- office left
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(358.3827, -1595.001, 31.14457),
	fixText = false,
	objHash = -425870000, -- gabz_davispd_singledoor_02
	objHeading = 50.000106811523,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- office right
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(363.2424, -1589.209, 31.14457),
	fixText = false,
	objHash = -425870000, -- gabz_davispd_singledoor_02
	objHeading = 230.00004577637,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- cell women (main floor)
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(369.067, -1605.688, 29.94213),
	fixText = true,
	objHash = -674638964, -- gabz_davispd_cell_door
	objHeading = 320.0,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- cell men (main floor)
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(368.2669, -1605.016, 29.94213),
	fixText = true,
	objHash = -674638964, -- gabz_davispd_cell_door
	objHeading = 140.00004577637,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- staircase left (from main floor)
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(384.4286, -1601.96, 30.14451),
	fixText = false,
	objHash = -1335406364, -- gabz_davispd_singledoor_01
	objHeading = 50.000118255615,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- staircase right (from main floor)
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(374.636, -1613.63, 30.14451),
	fixText = false,
	objHash = -1335406364, -- gabz_davispd_singledoor_01
	objHeading = 230.00004577637,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - mugshot
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(379.1723, -1603.826, 25.54451),
	fixText = false,
	objHash = -1335406364, -- gabz_davispd_singledoor_01
	objHeading = 320.0,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - observation
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(375.543, -1608.151, 25.54451),
	fixText = false,
	objHash = -1335406364, -- gabz_davispd_singledoor_01
	objHeading = 320.0,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - interrogation
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(371.9582, -1605.143, 25.54544),
	fixText = false,
	objHash = -728950481,
	objHeading = 140.00004577637,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - restroom
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(368.894, -1602.572, 25.54544),
	fixText = false,
	objHash = -1335406364, -- gabz_davispd_singledoor_01
	objHeading = 140.00004577637,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - cell women
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(375.0779, -1598.435, 25.34306),
	fixText = true,
	objHash = -674638964, -- gabz_davispd_cell_door
	objHeading = 140.00004577637,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - cell men
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(375.878, -1599.106, 25.34306),
	fixText = true,
	objHash = -674638964, -- gabz_davispd_cell_door
	objHeading = 320.0,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - hallway double door
table.insert(Config.DoorList, {
	doors = {
		{objHash = -1335406364, objHeading = 230.00004577637, objCoords = vector3(368.864, -1600.432, 25.54544)}, -- gabz_davispd_singledoor_01
		{objHash = -1335406364, objHeading = 50.000072479248, objCoords = vector3(370.4107, -1598.589, 25.54544)} -- gabz_davispd_singledoor_01
 },
	authorizedJobs = { ['police']=0 },
	slides = false,
	locked = true,
	maxDistance = 2.5,
	audioRemote = false,
	lockpick = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - forensics
table.insert(Config.DoorList, {
	doors = {
		{objHash = -425870000, objHeading = 140.00004577637, objCoords = vector3(367.8591, -1594.313, 25.54551)}, -- gabz_davispd_singledoor_02
		{objHash = -425870000, objHeading = 320.0, objCoords = vector3(369.7023, -1595.86, 25.54551)} -- gabz_davispd_singledoor_02
 },
	authorizedJobs = { ['police']=0 },
	slides = false,
	locked = true,
	maxDistance = 2.5,
	audioRemote = false,
	lockpick = false,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - armory
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(367.119, -1601.082, 25.54451),
	fixText = false,
	objHash = -1335406364, -- gabz_davispd_singledoor_01
	objHeading = 320.0,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - lockers
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(363.8884, -1595.472, 25.54544),
	fixText = false,
	objHash = -1335406364, -- gabz_davispd_singledoor_01
	objHeading = 230.00004577637,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - showers left
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(361.0061, -1595.953, 25.54544),
	fixText = false,
	objHash = -1335406364, -- gabz_davispd_singledoor_01
	objHeading = 319.99996948242,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- basement - showers right
table.insert(Config.DoorList, {
	authorizedJobs = { ['police']=0 },
	slides = false,
	garage = false,
	maxDistance = 2.0,
	objCoords = vector3(364.6354, -1591.628, 25.54544),
	fixText = false,
	objHash = -1335406364, -- gabz_davispd_singledoor_01
	objHeading = 319.99996948242,
	lockpick = false,
	audioRemote = false,
	locked = true,
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Parkinglot gate - doorname: prop_facgate_07b
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(397.8851, -1607.386, 28.34166),
	authorizedJobs = { ['police']=0 },
	objHash = 1286535678,
	maxDistance = 2.0,
	objHeading = 140.00001525879,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})

-- Parkinglot gatedoor - doorname: prop_fnclink_03gate5
table.insert(Config.DoorList, {
	garage = false,
	objCoords = vector3(391.8602, -1636.07, 29.97438),
	authorizedJobs = { ['police']=0 },
	objHash = -1156020871,
	maxDistance = 2.0,
	objHeading = 49.99995803833,
	audioRemote = false,
	slides = false,
	locked = true,
	lockpick = false,
	fixText = false,		
	-- oldMethod = true,
	-- audioLock = {['file'] = 'metal-locker.ogg', ['volume'] = 0.6},
	-- audioUnlock = {['file'] = 'metallic-creak.ogg', ['volume'] = 0.7},
	-- autoLock = 1000
})