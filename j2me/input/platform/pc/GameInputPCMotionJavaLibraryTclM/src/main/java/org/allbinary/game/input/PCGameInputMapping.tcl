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

if {[info object isa class ::PCGameInputMapping]} {
    oo::define ::PCGameInputMapping superclass ::PersistentInputMapping
} else {
oo::class create ::PCGameInputMapping {
    superclass ::PersistentInputMapping
}
}

oo::define ::PCGameInputMapping {
    method initDefaults_PCGameInputMapping {} {
    }
    method initFields_PCGameInputMapping {} {
        return
    }
    
    constructor {} {
        my initDefaults_PCGameInputMapping
        next [[::GamePersistanceStrings::getInstance] jget SAVED_INPUT_CONFIGURATION_RECORD_ID]
        my initFields_PCGameInputMapping
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args abeClientInformation
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget INIT]
        ::PCKeyFactory::getInstance
        ::TouchMotionGestureFactory::getInstance
        ::TrackballMotionGestureFactory::getInstance
        ::BasicTouchInputFactory::getInstance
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
        if {[expr {$input eq [[::PCKeyFactory::getInstance] jget DEL]}]} {
            return true
        } else {
            return false
        }
    }
    

    method isSystemInput {input} {
        return false
    }
}
jregisterclass {org.allbinary.game.input.PCGameInputMapping} ::PCGameInputMapping

namespace eval ::PCGameInputMapping {
}


