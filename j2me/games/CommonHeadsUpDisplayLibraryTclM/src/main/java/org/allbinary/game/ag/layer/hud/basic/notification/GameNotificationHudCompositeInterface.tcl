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
# package org.allbinary.game.ag.layer.hud.basic.notification

if {[info object isa class ::GameNotificationHudCompositeInterface]} {
    oo::define ::GameNotificationHudCompositeInterface superclass ::JObject
} else {
oo::class create ::GameNotificationHudCompositeInterface {
    superclass ::JObject
}
}

oo::define ::GameNotificationHudCompositeInterface {
    method initDefaults_GameNotificationHudCompositeInterface {} {
    }
    method initFields_GameNotificationHudCompositeInterface {} {
        return
    }
    

    method getGameNotificationHud {} {
        ::error [jexception AbstractMethodError getGameNotificationHud]
    }
}
jregisterclass {org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHudCompositeInterface} ::GameNotificationHudCompositeInterface

namespace eval ::GameNotificationHudCompositeInterface {
}


