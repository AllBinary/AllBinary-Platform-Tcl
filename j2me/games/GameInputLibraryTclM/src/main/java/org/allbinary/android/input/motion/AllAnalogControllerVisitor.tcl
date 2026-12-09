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

if {[info object isa class ::AllAnalogControllerVisitor]} {
    oo::define ::AllAnalogControllerVisitor superclass ::AnalogControllerVisitor
} else {
oo::class create ::AllAnalogControllerVisitor {
    superclass ::AnalogControllerVisitor
}
}

oo::define ::AllAnalogControllerVisitor {
    method initDefaults_AllAnalogControllerVisitor {} {
    }
    method initFields_AllAnalogControllerVisitor {} {
        return
    }

    constructor {} {
        my initDefaults_AllAnalogControllerVisitor
        next
        my initFields_AllAnalogControllerVisitor
    }
    
    method process {args} {
        if {[llength $args] == 2} {
            lassign $args allbinaryLayerManager analogLocationInputProcessor
        set analogLocationInputList [[::AnalogLocationInputFactory::getInstance] getList]
        set analogLocationInput {}
        for {set index [jint [expr {[$analogLocationInputList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set analogLocationInput [$analogLocationInputList get $index]
            $analogLocationInputProcessor process $allbinaryLayerManager $analogLocationInput
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.android.input.motion.AllAnalogControllerVisitor} ::AllAnalogControllerVisitor

namespace eval ::AllAnalogControllerVisitor {
}


