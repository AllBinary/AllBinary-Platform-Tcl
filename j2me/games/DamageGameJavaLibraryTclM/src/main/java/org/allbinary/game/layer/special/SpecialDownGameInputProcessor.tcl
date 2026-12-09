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

if {[info object isa class ::SpecialDownGameInputProcessor]} {
    oo::define ::SpecialDownGameInputProcessor superclass ::SpecialGameInputProcessor
} else {
oo::class create ::SpecialDownGameInputProcessor {
    superclass ::SpecialGameInputProcessor
}
}

oo::define ::SpecialDownGameInputProcessor {
    method initDefaults_SpecialDownGameInputProcessor {} {
    }
    method initFields_SpecialDownGameInputProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialDownGameInputProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_SpecialDownGameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget collidableDestroyableDamageableLayer] down
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialDownGameInputProcessor} ::SpecialDownGameInputProcessor

namespace eval ::SpecialDownGameInputProcessor {
}


