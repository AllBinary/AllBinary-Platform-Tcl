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

if {[info object isa class ::AnimationInterfaceCompositeInterface]} {
    oo::define ::AnimationInterfaceCompositeInterface superclass ::JObject
} else {
oo::class create ::AnimationInterfaceCompositeInterface {
    superclass ::JObject
}
}

oo::define ::AnimationInterfaceCompositeInterface {
    method initDefaults_AnimationInterfaceCompositeInterface {} {
    }
    method initFields_AnimationInterfaceCompositeInterface {} {
        return
    }
    

    method getAnimationInterface {} {
        ::error [jexception AbstractMethodError getAnimationInterface]
    }
}
jregisterclass {org.allbinary.animation.AnimationInterfaceCompositeInterface} ::AnimationInterfaceCompositeInterface

namespace eval ::AnimationInterfaceCompositeInterface {
}


