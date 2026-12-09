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

if {[info object isa class ::SequentialAnimationInterface]} {
    oo::define ::SequentialAnimationInterface superclass ::JObject
} else {
oo::class create ::SequentialAnimationInterface {
    superclass ::JObject
}
}

oo::define ::SequentialAnimationInterface {
    method initDefaults_SequentialAnimationInterface {} {
    }
    method initFields_SequentialAnimationInterface {} {
        return
    }
    

    method getSize {} {
        ::error [jexception AbstractMethodError getSize]
    }
    

    method previousFrame {} {
        ::error [jexception AbstractMethodError previousFrame]
    }
}
jregisterclass {org.allbinary.animation.SequentialAnimationInterface} ::SequentialAnimationInterface {::AnimationInterface ::SequenceInterface}

namespace eval ::SequentialAnimationInterface {
}


