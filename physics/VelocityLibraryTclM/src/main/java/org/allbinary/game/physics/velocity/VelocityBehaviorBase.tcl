# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

if {[info object isa class ::VelocityBehaviorBase]} {
    oo::define ::VelocityBehaviorBase superclass ::JObject
} else {
oo::class create ::VelocityBehaviorBase {
    superclass ::JObject
}
}

oo::define ::VelocityBehaviorBase {
    method initDefaults_VelocityBehaviorBase {} {
    }
    method initFields_VelocityBehaviorBase {} {
        return
    }

    constructor {} {
        my initDefaults_VelocityBehaviorBase
        next
        my initFields_VelocityBehaviorBase
    }
    

    method reduce {velocityProperties nominator denominator} {
    }
    

    method reduceX {velocityProperties nominator denominator} {
    }
    

    method reduceY {velocityProperties nominator denominator} {
    }
}
jregisterclass {org.allbinary.game.physics.velocity.VelocityBehaviorBase} ::VelocityBehaviorBase

namespace eval ::VelocityBehaviorBase {
}


