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

if {[info object isa class ::VectorAnimationFactoryInterface]} {
    oo::define ::VectorAnimationFactoryInterface superclass ::JObject
} else {
oo::class create ::VectorAnimationFactoryInterface {
    superclass ::JObject
}
}

oo::define ::VectorAnimationFactoryInterface {
    method initDefaults_VectorAnimationFactoryInterface {} {
    }
    method initFields_VectorAnimationFactoryInterface {} {
        return
    }
    

    method getInstance {points basicColor} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.animation.VectorAnimationFactoryInterface} ::VectorAnimationFactoryInterface

namespace eval ::VectorAnimationFactoryInterface {
}


