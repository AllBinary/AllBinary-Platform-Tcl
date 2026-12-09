#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

if {[info object isa class ::GameEventHandlerUtil]} {
    oo::define ::GameEventHandlerUtil superclass ::JObject
} else {
oo::class create ::GameEventHandlerUtil {
    superclass ::JObject
}
}

oo::define ::GameEventHandlerUtil {
    method initDefaults_GameEventHandlerUtil {} {
    }
    method initFields_GameEventHandlerUtil {} {
        return
    }

    constructor {} {
        my initDefaults_GameEventHandlerUtil
        next
        my initFields_GameEventHandlerUtil
    }
    
}
jregisterclass {org.allbinary.game.displayable.canvas.GameEventHandlerUtil} ::GameEventHandlerUtil

namespace eval ::GameEventHandlerUtil {
    proc removeAllListeners {} {
        [::UpGameKeyEventHandler::getInstance] removeAllListeners
        [::DownGameKeyEventHandler::getInstance] removeAllListeners
    }
}


