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

if {[info object isa class ::HealthInterfaceCompositeInterface]} {
    oo::define ::HealthInterfaceCompositeInterface superclass ::JObject
} else {
oo::class create ::HealthInterfaceCompositeInterface {
    superclass ::JObject
}
}

oo::define ::HealthInterfaceCompositeInterface {
    method initDefaults_HealthInterfaceCompositeInterface {} {
    }
    method initFields_HealthInterfaceCompositeInterface {} {
        return
    }
    

    method getHealthInterface {} {
        ::error [jexception AbstractMethodError getHealthInterface]
    }
}
jregisterclass {org.allbinary.game.health.HealthInterfaceCompositeInterface} ::HealthInterfaceCompositeInterface

namespace eval ::HealthInterfaceCompositeInterface {
}


