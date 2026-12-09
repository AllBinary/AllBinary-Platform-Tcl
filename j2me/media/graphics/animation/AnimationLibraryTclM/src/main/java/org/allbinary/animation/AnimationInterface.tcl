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

if {[info object isa class ::AnimationInterface]} {
    oo::define ::AnimationInterface superclass ::JObject
} else {
oo::class create ::AnimationInterface {
    superclass ::JObject
}
}

oo::define ::AnimationInterface {
    method initDefaults_AnimationInterface {} {
    }
    method initFields_AnimationInterface {} {
        return
    }
    

    method nextFrame {} {
        ::error [jexception AbstractMethodError nextFrame]
    }
    

    method paintThreedXYZ {graphics x y z} {
        ::error [jexception AbstractMethodError paintThreedXYZ]
    }
}
jregisterclass {org.allbinary.animation.AnimationInterface} ::AnimationInterface {::LocationPaintableInterface}

namespace eval ::AnimationInterface {
}


