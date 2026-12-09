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
# package org.allbinary.game.multiplayer.client

if {[info object isa class ::PingInfoCompositeInterface]} {
    oo::define ::PingInfoCompositeInterface superclass ::JObject
} else {
oo::class create ::PingInfoCompositeInterface {
    superclass ::JObject
}
}

oo::define ::PingInfoCompositeInterface {
    method initDefaults_PingInfoCompositeInterface {} {
    }
    method initFields_PingInfoCompositeInterface {} {
        return
    }
    

    method setPingInfo {show} {
        ::error [jexception AbstractMethodError setPingInfo]
    }
}
jregisterclass {org.allbinary.game.multiplayer.client.PingInfoCompositeInterface} ::PingInfoCompositeInterface

namespace eval ::PingInfoCompositeInterface {
}


