fx_version 'cerulean'
game 'gta5'

author 'EnderDevelopment'
description 'A FiveM resource with a Persian standalone report panel'
version '1.0.0'

dependencies {
    'essentialmode',
    'chat'
}

client_scripts {
    'client/main.lua'
}

server_scripts {
    'server/main.lua'
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js'
}