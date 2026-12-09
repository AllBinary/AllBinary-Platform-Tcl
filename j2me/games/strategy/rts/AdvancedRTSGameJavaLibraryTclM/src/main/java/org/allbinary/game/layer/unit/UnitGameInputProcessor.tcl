# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.unit
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameInputProcessor}

if {[info object isa class ::UnitGameInputProcessor]} {
    oo::define ::UnitGameInputProcessor superclass ::GameInputProcessor
} else {
oo::class create ::UnitGameInputProcessor {
    superclass ::GameInputProcessor
}
}

oo::define ::UnitGameInputProcessor {
    method initDefaults_UnitGameInputProcessor {} {
        my jset unitLayer {}
    }
    method initFields_UnitGameInputProcessor {} {
        
        return
    }
    
    constructor {unitLayer} {
        my initDefaults_UnitGameInputProcessor
        next
        my initFields_UnitGameInputProcessor
        my jset unitLayer $unitLayer
    }
}
jregisterclass {org.allbinary.game.layer.unit.UnitGameInputProcessor} ::UnitGameInputProcessor

namespace eval ::UnitGameInputProcessor {
}


