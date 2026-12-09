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
# package org.allbinary.graphics.form.item
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Visitor}

if {[info object isa class ::LimitCommandsVisitor]} {
    oo::define ::LimitCommandsVisitor superclass ::Visitor
} else {
oo::class create ::LimitCommandsVisitor {
    superclass ::Visitor
}
}

oo::define ::LimitCommandsVisitor {
    method initDefaults_LimitCommandsVisitor {} {
        my jset isNotSmallDisplay false
    }
    method initFields_LimitCommandsVisitor {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_LimitCommandsVisitor
        next
        my initFields_LimitCommandsVisitor
        set displayInfo [::DisplayInfoSingleton::getInstance]
        my jset isNotSmallDisplay [expr {[expr {[$displayInfo isPortrait] && [expr {[$displayInfo getLastHeight] > [[::ScreenInfo::getInstance] jget SMALL_WIDTH]}]}] || [expr {[expr {![$displayInfo isPortrait]}] && [expr {[$displayInfo getLastHeight] > [[::ScreenInfo::getInstance] jget SMALL_HEIGHT]}]}]}]
    }
    

    method visit {anyType} {
        set command $anyType
        set booleanFactory [::BooleanFactory::getInstance]
        if {[expr {[expr {[expr {[my jget isNotSmallDisplay] || [expr {[$command getPriority] == 1}]}] || [expr {$command eq [[::GameCommandsFactory::getInstance] jget EXIT_COMMAND]}]}] || [expr {$command eq [[::GameCommandsFactory::getInstance] jget EXIT_WITHOUT_PROGRESS_COMMAND]}]}]} {
            return [$booleanFactory jget TRUE]
        } else {
            return [$booleanFactory jget FALSE]
        }
    }
}
jregisterclass {org.allbinary.graphics.form.item.LimitCommandsVisitor} ::LimitCommandsVisitor

namespace eval ::LimitCommandsVisitor {
}


