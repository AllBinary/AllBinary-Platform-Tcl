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
# package org.allbinary.animation

if {[info object isa class ::RotationAnimationInterface]} {
    oo::define ::RotationAnimationInterface superclass ::JObject
} else {
oo::class create ::RotationAnimationInterface {
    superclass ::JObject
}
}

oo::define ::RotationAnimationInterface {
    method initDefaults_RotationAnimationInterface {} {
    }
    method initFields_RotationAnimationInterface {} {
        return
    }
    

    method getAngleInfoP {} {
        ::error [jexception AbstractMethodError getAngleInfoP]
    }
    

    method nextRotation {} {
        ::error [jexception AbstractMethodError nextRotation]
    }
    

    method previousRotation {} {
        ::error [jexception AbstractMethodError previousRotation]
    }
}
jregisterclass {org.allbinary.animation.RotationAnimationInterface} ::RotationAnimationInterface {::IndexedAnimationInterface ::DirectionalInterface}

namespace eval ::RotationAnimationInterface {
}


