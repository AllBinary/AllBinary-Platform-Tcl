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
# package org.allbinary.game.physics.velocity

if {[info object isa class ::VelocityInterfaceCompositeInterface]} {
    oo::define ::VelocityInterfaceCompositeInterface superclass ::JObject
} else {
oo::class create ::VelocityInterfaceCompositeInterface {
    superclass ::JObject
}
}

oo::define ::VelocityInterfaceCompositeInterface {
    method initDefaults_VelocityInterfaceCompositeInterface {} {
    }
    method initFields_VelocityInterfaceCompositeInterface {} {
        return
    }
    

    method getVelocityProperties {} {
        ::error [jexception AbstractMethodError getVelocityProperties]
    }
}
jregisterclass {org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface} ::VelocityInterfaceCompositeInterface

namespace eval ::VelocityInterfaceCompositeInterface {
}


