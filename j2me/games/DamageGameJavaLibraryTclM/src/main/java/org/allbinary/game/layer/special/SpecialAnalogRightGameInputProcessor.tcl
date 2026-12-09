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

if {[info object isa class ::SpecialAnalogRightGameInputProcessor]} {
    oo::define ::SpecialAnalogRightGameInputProcessor superclass ::SpecialGameInputProcessor
} else {
oo::class create ::SpecialAnalogRightGameInputProcessor {
    superclass ::SpecialGameInputProcessor
}
}

oo::define ::SpecialAnalogRightGameInputProcessor {
    method initDefaults_SpecialAnalogRightGameInputProcessor {} {
    }
    method initFields_SpecialAnalogRightGameInputProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialAnalogRightGameInputProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_SpecialAnalogRightGameInputProcessor
    }
    

    method processAnalog {allbinaryLayerManager gameKeyEvent xAnalogValue} {
        [my jget collidableDestroyableDamageableLayer] rightAnalog $xAnalogValue
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialAnalogRightGameInputProcessor} ::SpecialAnalogRightGameInputProcessor

namespace eval ::SpecialAnalogRightGameInputProcessor {
}


