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
# package org.allbinary.game.physics.acceleration

if {[info object isa class ::BasicAccelerationProperties]} {
    oo::define ::BasicAccelerationProperties superclass ::JObject
} else {
oo::class create ::BasicAccelerationProperties {
    superclass ::JObject
}
}

oo::define ::BasicAccelerationProperties {
    method initDefaults_BasicAccelerationProperties {} {
        my jset forward 0
        my jset reverse 0
    }
    method initFields_BasicAccelerationProperties {} {
        
        
        return
    }
    
    constructor {forward reverse} {
        my initDefaults_BasicAccelerationProperties
        next
        my initFields_BasicAccelerationProperties
        my setForward $forward
        my setReverse $reverse
    }
    

    method setReverse {reverse} {
        my jset reverse $reverse
    }
    

    method getReverse {} {
        return [my jget reverse]
    }
    

    method setForward {forward} {
        my jset forward $forward
    }
    

    method getForward {} {
        return [my jget forward]
    }
}
jregisterclass {org.allbinary.game.physics.acceleration.BasicAccelerationProperties} ::BasicAccelerationProperties

namespace eval ::BasicAccelerationProperties {
}


