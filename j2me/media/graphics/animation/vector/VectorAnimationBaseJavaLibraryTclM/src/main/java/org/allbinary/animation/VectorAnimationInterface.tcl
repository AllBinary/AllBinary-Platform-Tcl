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

if {[info object isa class ::VectorAnimationInterface]} {
    oo::define ::VectorAnimationInterface superclass ::JObject
} else {
oo::class create ::VectorAnimationInterface {
    superclass ::JObject
}
}

oo::define ::VectorAnimationInterface {
    method initDefaults_VectorAnimationInterface {} {
    }
    method initFields_VectorAnimationInterface {} {
        return
    }
    

    method getPoints {frame} {
        ::error [jexception AbstractMethodError getPoints]
    }
}
jregisterclass {org.allbinary.animation.VectorAnimationInterface} ::VectorAnimationInterface {::IndexedAnimationInterface ::ColorCompositeInterface}

namespace eval ::VectorAnimationInterface {
}


