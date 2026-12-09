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

if {[info object isa class ::RotationAnimationInterfaceCompositeInterface]} {
    oo::define ::RotationAnimationInterfaceCompositeInterface superclass ::JObject
} else {
oo::class create ::RotationAnimationInterfaceCompositeInterface {
    superclass ::JObject
}
}

oo::define ::RotationAnimationInterfaceCompositeInterface {
    method initDefaults_RotationAnimationInterfaceCompositeInterface {} {
    }
    method initFields_RotationAnimationInterfaceCompositeInterface {} {
        return
    }
    

    method getRotationAnimationInterface {} {
        ::error [jexception AbstractMethodError getRotationAnimationInterface]
    }
    

    method setFrame {index} {
        ::error [jexception AbstractMethodError setFrame]
    }
}
jregisterclass {org.allbinary.animation.RotationAnimationInterfaceCompositeInterface} ::RotationAnimationInterfaceCompositeInterface {::IndexedAnimationInterfaceCompositeInterface}

namespace eval ::RotationAnimationInterfaceCompositeInterface {
}


