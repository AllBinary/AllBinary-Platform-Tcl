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

if {[info object isa class ::AnimationInterfaceFactoryInterface]} {
    oo::define ::AnimationInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::AnimationInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::AnimationInterfaceFactoryInterface {
    method initDefaults_AnimationInterfaceFactoryInterface {} {
    }
    method initFields_AnimationInterfaceFactoryInterface {} {
        return
    }
    

    method getInstance {instanceId} {
        ::error [jexception AbstractMethodError getInstance]
    }
    

    method setInitialScale {scaleProperties} {
        ::error [jexception AbstractMethodError setInitialScale]
    }
}
jregisterclass {org.allbinary.animation.AnimationInterfaceFactoryInterface} ::AnimationInterfaceFactoryInterface {::BasicAnimationInterfaceFactoryInterface}

namespace eval ::AnimationInterfaceFactoryInterface {
}


