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

if {[info object isa class ::SpecialGameInputProcessor]} {
    oo::define ::SpecialGameInputProcessor superclass ::GameInputProcessor
} else {
oo::class create ::SpecialGameInputProcessor {
    superclass ::GameInputProcessor
}
}

oo::define ::SpecialGameInputProcessor {
    method initDefaults_SpecialGameInputProcessor {} {
        my variable collidableDestroyableDamageableLayer
        set collidableDestroyableDamageableLayer {}
    }
    method initFields_SpecialGameInputProcessor {} {
        
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialGameInputProcessor
        next
        my jset collidableDestroyableDamageableLayer $collidableDestroyableDamageableLayer
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialGameInputProcessor} ::SpecialGameInputProcessor

namespace eval ::SpecialGameInputProcessor {
}


