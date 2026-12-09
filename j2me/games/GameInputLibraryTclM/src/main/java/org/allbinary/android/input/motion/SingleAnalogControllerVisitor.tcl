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
# package org.allbinary.android.input.motion
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AnalogControllerVisitor}

if {[info object isa class ::SingleAnalogControllerVisitor]} {
    oo::define ::SingleAnalogControllerVisitor superclass ::AnalogControllerVisitor
} else {
oo::class create ::SingleAnalogControllerVisitor {
    superclass ::AnalogControllerVisitor
}
}

oo::define ::SingleAnalogControllerVisitor {
    method initDefaults_SingleAnalogControllerVisitor {} {
        my jset playerInputId 0
    }
    method initFields_SingleAnalogControllerVisitor {} {
        
        return
    }
    
    constructor {playerInputId} {
        my initDefaults_SingleAnalogControllerVisitor
        next
        my initFields_SingleAnalogControllerVisitor
        my jset playerInputId $playerInputId
    }
    
    method process {args} {
        if {[llength $args] == 2} {
            lassign $args allbinaryLayerManager analogLocationInputProcessor
        set analogLocationInput [[::AnalogLocationInputFactory::getInstance] getInstanceForPlayer [my jget playerInputId]]
        $analogLocationInputProcessor process $allbinaryLayerManager $analogLocationInput
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.android.input.motion.SingleAnalogControllerVisitor} ::SingleAnalogControllerVisitor

namespace eval ::SingleAnalogControllerVisitor {
}


