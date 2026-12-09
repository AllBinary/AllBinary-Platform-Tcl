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
# package org.allbinary.game.physics

if {[info object isa class ::FrictionProperties]} {
    oo::define ::FrictionProperties superclass ::JObject
} else {
oo::class create ::FrictionProperties {
    superclass ::JObject
}
}

oo::define ::FrictionProperties {
    method initDefaults_FrictionProperties {} {
    }
    method initFields_FrictionProperties {} {
        return
    }
    
    constructor {} {
        my initDefaults_FrictionProperties
        next
        my initFields_FrictionProperties
    }
    

    method friction {velocityProperties nominator} {
        [::DragVelocityBehavior::staticGet_instance] reduce $velocityProperties $nominator [::FrictionData::getFrictionDenominator]
    }
}
jregisterclass {org.allbinary.game.physics.FrictionProperties} ::FrictionProperties

namespace eval ::FrictionProperties {
}


