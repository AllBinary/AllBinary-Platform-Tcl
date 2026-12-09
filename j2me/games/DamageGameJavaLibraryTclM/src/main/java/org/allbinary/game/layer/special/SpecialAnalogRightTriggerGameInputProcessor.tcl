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

if {[info object isa class ::SpecialAnalogRightTriggerGameInputProcessor]} {
    oo::define ::SpecialAnalogRightTriggerGameInputProcessor superclass ::SpecialGameInputProcessor
} else {
oo::class create ::SpecialAnalogRightTriggerGameInputProcessor {
    superclass ::SpecialGameInputProcessor
}
}

oo::define ::SpecialAnalogRightTriggerGameInputProcessor {
    method initDefaults_SpecialAnalogRightTriggerGameInputProcessor {} {
    }
    method initFields_SpecialAnalogRightTriggerGameInputProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialAnalogRightTriggerGameInputProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_SpecialAnalogRightTriggerGameInputProcessor
    }
    

    method processAnalog {allbinaryLayerManager gameKeyEvent yAnalogValue} {
        [my jget collidableDestroyableDamageableLayer] rightTrigger $allbinaryLayerManager $gameKeyEvent $yAnalogValue
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialAnalogRightTriggerGameInputProcessor} ::SpecialAnalogRightTriggerGameInputProcessor

namespace eval ::SpecialAnalogRightTriggerGameInputProcessor {
}


