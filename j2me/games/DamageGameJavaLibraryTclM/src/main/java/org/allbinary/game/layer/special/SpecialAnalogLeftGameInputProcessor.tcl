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

if {[info object isa class ::SpecialAnalogLeftGameInputProcessor]} {
    oo::define ::SpecialAnalogLeftGameInputProcessor superclass ::SpecialGameInputProcessor
} else {
oo::class create ::SpecialAnalogLeftGameInputProcessor {
    superclass ::SpecialGameInputProcessor
}
}

oo::define ::SpecialAnalogLeftGameInputProcessor {
    method initDefaults_SpecialAnalogLeftGameInputProcessor {} {
    }
    method initFields_SpecialAnalogLeftGameInputProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialAnalogLeftGameInputProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_SpecialAnalogLeftGameInputProcessor
    }
    

    method processAnalog {allbinaryLayerManager gameKeyEvent xAnalogValue} {
        [my jget collidableDestroyableDamageableLayer] leftAnalog $xAnalogValue
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialAnalogLeftGameInputProcessor} ::SpecialAnalogLeftGameInputProcessor

namespace eval ::SpecialAnalogLeftGameInputProcessor {
}


