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

if {[info object isa class ::ProceduralAnimationInterfaceFactoryInterface]} {
    oo::define ::ProceduralAnimationInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::ProceduralAnimationInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::ProceduralAnimationInterfaceFactoryInterface {
    method initDefaults_ProceduralAnimationInterfaceFactoryInterface {} {
    }
    method initFields_ProceduralAnimationInterfaceFactoryInterface {} {
        return
    }
    

    method getInstanceAnimation {animationInterface} {
        ::error [jexception AbstractMethodError getInstanceAnimation]
    }
}
jregisterclass {org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface} ::ProceduralAnimationInterfaceFactoryInterface {::BasicAnimationInterfaceFactoryInterface}

namespace eval ::ProceduralAnimationInterfaceFactoryInterface {
}


