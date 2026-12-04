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
# package org.allbinary.game.layer.special
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameInputProcessor}

if {[info object isa class ::SpecialGameInputInterfaceProcessor]} {
    oo::define ::SpecialGameInputInterfaceProcessor superclass ::GameInputProcessor
} else {
oo::class create ::SpecialGameInputInterfaceProcessor {
    superclass ::GameInputProcessor
}
}

oo::define ::SpecialGameInputInterfaceProcessor {
    method initFields_SpecialGameInputInterfaceProcessor {} {
        my jset specialGameInputInterface {}
        
        return
    }
    

    constructor {collidableDestroyableDamageableLayer} {
        next
        my initFields_SpecialGameInputInterfaceProcessor
        my jset specialGameInputInterface $collidableDestroyableDamageableLayer
    }
}

namespace eval ::SpecialGameInputInterfaceProcessor {
}


