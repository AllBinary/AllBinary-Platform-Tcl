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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PersistentInputMapping}

if {[info object isa class ::J2MEGameInputMapping]} {
    oo::define ::J2MEGameInputMapping superclass ::PersistentInputMapping
} else {
oo::class create ::J2MEGameInputMapping {
    superclass ::PersistentInputMapping
}
}

oo::define ::J2MEGameInputMapping {
    method initDefaults_J2MEGameInputMapping {} {
    }
    method initFields_J2MEGameInputMapping {} {
        return
    }
    
    constructor {} {
        my initDefaults_J2MEGameInputMapping
        next [[::GamePersistanceStrings::getInstance] jget SAVED_INPUT_CONFIGURATION_RECORD_ID]
        my initFields_J2MEGameInputMapping
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args abeClientInformation
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget INIT]
        [::J2MEKeyFactory::getInstance] init
        my [jsupermethod [self class] init] $abeClientInformation
        if {[expr {[expr {[my getTotalMapped] == 0}] || [my isDefaultNew]}]} {
            [my getInputMapping] addMapping [my getDefault]
            my save $abeClientInformation
        }
            return
        }
        return [next {*}$args]
    }
    

    method isDelete {input} {
        if {[expr {$input eq [[::GameKeyFactory::getInstance] jget GAME_D]}]} {
            return true
        } else {
            return false
        }
    }
    

    method isSystemInput {input} {
        return false
    }
}
jregisterclass {org.allbinary.game.input.J2MEGameInputMapping} ::J2MEGameInputMapping

namespace eval ::J2MEGameInputMapping {
}


