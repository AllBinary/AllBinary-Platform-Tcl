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

if {[info object isa class ::SpecialAnalogUpGameInputProcessor]} {
    oo::define ::SpecialAnalogUpGameInputProcessor superclass ::SpecialGameInputProcessor
} else {
oo::class create ::SpecialAnalogUpGameInputProcessor {
    superclass ::SpecialGameInputProcessor
}
}

oo::define ::SpecialAnalogUpGameInputProcessor {
    method initDefaults_SpecialAnalogUpGameInputProcessor {} {
    }
    method initFields_SpecialAnalogUpGameInputProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialAnalogUpGameInputProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_SpecialAnalogUpGameInputProcessor
    }
    

    method processAnalog {allbinaryLayerManager gameKeyEvent yAnalogValue} {
        [my jget collidableDestroyableDamageableLayer] upAnalog $yAnalogValue
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialAnalogUpGameInputProcessor} ::SpecialAnalogUpGameInputProcessor

namespace eval ::SpecialAnalogUpGameInputProcessor {
}


