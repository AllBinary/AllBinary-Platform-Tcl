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
# package org.allbinary.game.physics.acceleration

if {[info object isa class ::AccelerateableInterface]} {
    oo::define ::AccelerateableInterface superclass ::JObject
} else {
oo::class create ::AccelerateableInterface {
    superclass ::JObject
}
}

oo::define ::AccelerateableInterface {
    method initDefaults_AccelerateableInterface {} {
    }
    method initFields_AccelerateableInterface {} {
        return
    }
    

    method accelerate {accelerate} {
        ::error [jexception AbstractMethodError accelerate]
    }
}
jregisterclass {org.allbinary.game.physics.acceleration.AccelerateableInterface} ::AccelerateableInterface

namespace eval ::AccelerateableInterface {
}


