fx_version 'cerulean'
game 'gta5'

name 'wizzard_interaction'
author 'WIZZARD Interactive'
description 'Standalone physical interaction and authoritative ownership learning lab'
version '1.0.0'

dependency '/onesync'

shared_script 'shared/config.lua'
server_scripts {
    'core/model.lua',
    'core/request_guard.lua',
    'core/interaction.lua',
    'server/world.lua',
    'server/service.lua',
    'server/main.lua'
}
client_scripts {
    'client/sync.lua',
    'client/physics.lua',
    'client/animation.lua',
    'client/controller.lua'
}
