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
# package org.allbinary.game.layer

if {[info object isa class ::VehiclePropertiesCompositeInterface]} {
    oo::define ::VehiclePropertiesCompositeInterface superclass ::JObject
} else {
oo::class create ::VehiclePropertiesCompositeInterface {
    superclass ::JObject
}
}

oo::define ::VehiclePropertiesCompositeInterface {
    method initDefaults_VehiclePropertiesCompositeInterface {} {
    }
    method initFields_VehiclePropertiesCompositeInterface {} {
        return
    }
    

    method getVehicleProperties {} {
        ::error [jexception AbstractMethodError getVehicleProperties]
    }
}
jregisterclass {org.allbinary.game.layer.VehiclePropertiesCompositeInterface} ::VehiclePropertiesCompositeInterface

namespace eval ::VehiclePropertiesCompositeInterface {
}


