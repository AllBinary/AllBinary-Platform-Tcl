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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::FrictionProperties}

if {[info object isa class ::VehicleFrictionProperties]} {
    oo::define ::VehicleFrictionProperties superclass ::FrictionProperties
} else {
oo::class create ::VehicleFrictionProperties {
    superclass ::FrictionProperties
}
}

oo::define ::VehicleFrictionProperties {
    method initDefaults_VehicleFrictionProperties {} {
        my variable TIRE_FRICTION_NOMINATOR BRAKE_FRICTION_NOMINATOR AIR_FRICTION_NOMINATOR CRASH_FRICTION_NOMINATOR
        set TIRE_FRICTION_NOMINATOR 0
        set BRAKE_FRICTION_NOMINATOR 0
        set AIR_FRICTION_NOMINATOR 0
        set CRASH_FRICTION_NOMINATOR 0
    }
    method initFields_VehicleFrictionProperties {} {
        
        
        
        
        return
    }
    
    constructor {tireFriction brakeFriction airFriction crashFriction} {
        my initDefaults_VehicleFrictionProperties
        next
        my jset TIRE_FRICTION_NOMINATOR [jint [expr {[::FrictionData::getFrictionDenominator] - $tireFriction}]]
        my jset BRAKE_FRICTION_NOMINATOR [jint [expr {[::FrictionData::getFrictionDenominator] - $brakeFriction}]]
        my jset AIR_FRICTION_NOMINATOR [jint [expr {[::FrictionData::getFrictionDenominator] - $airFriction}]]
        my jset CRASH_FRICTION_NOMINATOR [jint [expr {[::FrictionData::getFrictionDenominator] - $crashFriction}]]
    }
    

    method getTireFrictionNominator {} {
        return [my jget TIRE_FRICTION_NOMINATOR]
    }
    

    method getBrakeFrictionNominator {} {
        return [my jget BRAKE_FRICTION_NOMINATOR]
    }
    

    method getAirFrictionNominator {} {
        return [my jget AIR_FRICTION_NOMINATOR]
    }
    

    method getCrashFrictionNominator {} {
        return [my jget CRASH_FRICTION_NOMINATOR]
    }
}
jregisterclass {org.allbinary.game.layer.VehicleFrictionProperties} ::VehicleFrictionProperties

namespace eval ::VehicleFrictionProperties {
}


