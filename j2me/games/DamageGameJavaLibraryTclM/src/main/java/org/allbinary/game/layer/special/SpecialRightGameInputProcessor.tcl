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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SpecialGameInputProcessor}

if {[info object isa class ::SpecialRightGameInputProcessor]} {
    oo::define ::SpecialRightGameInputProcessor superclass ::SpecialGameInputProcessor
} else {
oo::class create ::SpecialRightGameInputProcessor {
    superclass ::SpecialGameInputProcessor
}
}

oo::define ::SpecialRightGameInputProcessor {
    method initDefaults_SpecialRightGameInputProcessor {} {
    }
    method initFields_SpecialRightGameInputProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialRightGameInputProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_SpecialRightGameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget collidableDestroyableDamageableLayer] right
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialRightGameInputProcessor} ::SpecialRightGameInputProcessor

namespace eval ::SpecialRightGameInputProcessor {
}


