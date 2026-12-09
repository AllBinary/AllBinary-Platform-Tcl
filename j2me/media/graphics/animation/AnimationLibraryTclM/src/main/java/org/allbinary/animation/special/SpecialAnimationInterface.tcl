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
# package org.allbinary.animation.special

if {[info object isa class ::SpecialAnimationInterface]} {
    oo::define ::SpecialAnimationInterface superclass ::JObject
} else {
oo::class create ::SpecialAnimationInterface {
    superclass ::JObject
}
}

oo::define ::SpecialAnimationInterface {
    method initDefaults_SpecialAnimationInterface {} {
    }
    method initFields_SpecialAnimationInterface {} {
        return
    }
    

    method setLastFrame {} {
        ::error [jexception AbstractMethodError setLastFrame]
    }
    

    method isComplete {} {
        ::error [jexception AbstractMethodError isComplete]
    }
}
jregisterclass {org.allbinary.animation.special.SpecialAnimationInterface} ::SpecialAnimationInterface {::IndexedAnimationInterface}

namespace eval ::SpecialAnimationInterface {
}


