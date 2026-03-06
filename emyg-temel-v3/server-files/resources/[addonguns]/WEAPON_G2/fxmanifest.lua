fx_version 'cerulean'
games {'gta5'}
description 'Markomods.com G2'

files{
	'**/markomods-g2-components.meta',
	'**/markomods-g2-archetypes.meta',
	'**/markomods-g2-animations.meta',
	'**/markomods-g2-pedpersonality.meta',
	'**/markomods-g2.meta',
}

data_file 'WEAPONCOMPONENTSINFO_FILE' '**/markomods-g2-components.meta'
data_file 'WEAPON_METADATA_FILE' '**/markomods-g2-archetypes.meta'
data_file 'WEAPON_ANIMATIONS_FILE' '**/markomods-g2-animations.meta'
data_file 'PED_PERSONALITY_FILE' '**/markomods-g2-pedpersonality.meta'
data_file 'WEAPONINFO_FILE' '**/markomods-g2.meta'

client_script 'cl_weaponNames.lua'