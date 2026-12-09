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
# package org.allbinary.game.health

if {[info object isa class ::HealthListenerInterface]} {
    oo::define ::HealthListenerInterface superclass ::JObject
} else {
oo::class create ::HealthListenerInterface {
    superclass ::JObject
}
}

oo::define ::HealthListenerInterface {
    method initDefaults_HealthListenerInterface {} {
    }
    method initFields_HealthListenerInterface {} {
        return
    }
    

    method onHealthChange {} {
        ::error [jexception AbstractMethodError onHealthChange]
    }
}
jregisterclass {org.allbinary.game.health.HealthListenerInterface} ::HealthListenerInterface

namespace eval ::HealthListenerInterface {
}


