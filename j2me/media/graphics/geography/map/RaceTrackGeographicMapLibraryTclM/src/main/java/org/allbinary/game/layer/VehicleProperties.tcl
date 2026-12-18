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

if {[info object isa class ::VehicleProperties]} {
    oo::define ::VehicleProperties superclass ::JObject
} else {
oo::class create ::VehicleProperties {
    superclass ::JObject
}
}

oo::define ::VehicleProperties {
    method initDefaults_VehicleProperties {} {
        my variable velocityProperties vehicleFrictionProperties
        set velocityProperties {}
        set vehicleFrictionProperties {}
    }
    method initFields_VehicleProperties {} {
        
        
        return
    }
    
    constructor {velocityProperties vehicleFrictionProperties} {
        my initDefaults_VehicleProperties
        next
        my jset velocityProperties $velocityProperties
        my jset vehicleFrictionProperties $vehicleFrictionProperties
    }
    

    method getVehicleFrictionProperties {} {
        return [my jget vehicleFrictionProperties]
    }
    

    method setVehicleFrictionProperties {vehicleFrictionProperties} {
        my jset vehicleFrictionProperties $vehicleFrictionProperties
    }
    

    method getVelocityProperties {} {
        return [my jget velocityProperties]
    }
}
jregisterclass {org.allbinary.game.layer.VehicleProperties} ::VehicleProperties

namespace eval ::VehicleProperties {
}


