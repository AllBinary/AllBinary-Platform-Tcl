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
# package org.allbinary.input.motion.button

if {[info object isa class ::TouchButtonLocationHelper]} {
    oo::define ::TouchButtonLocationHelper superclass ::JObject
} else {
oo::class create ::TouchButtonLocationHelper {
    superclass ::JObject
}
}

oo::define ::TouchButtonLocationHelper {
    method initDefaults_TouchButtonLocationHelper {} {
        my variable totalColumns totalRows columnsRemainder rowsRemainder columnsRemainderHalf rowsRemainderHalf
        set totalColumns 0
        set totalRows 0
        set columnsRemainder 0
        set rowsRemainder 0
        set columnsRemainderHalf 0
        set rowsRemainderHalf 0
    }
    method initFields_TouchButtonLocationHelper {} {
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_TouchButtonLocationHelper
        next
        set buttonSize [[::CommonButtons::getInstance] jget STANDARD_BUTTON_SIZE]
        set displayInfo [::DisplayInfoSingleton::getInstance]
        my jset totalColumns [expr {round([expr {[expr {double([$displayInfo getLastWidth])}] / [expr {double($buttonSize)}]}])}]
        my jset totalRows [expr {round([expr {[expr {double([$displayInfo getLastHeight])}] / [expr {double($buttonSize)}]}])}]
        my jset columnsRemainder [jrem [$displayInfo getLastWidth] $buttonSize]
        my jset columnsRemainderHalf [expr {[my jget columnsRemainder] >> 1}]
        my jset rowsRemainder [jrem [$displayInfo getLastHeight] $buttonSize]
        my jset rowsRemainderHalf [expr {[my jget rowsRemainder] >> 1}]
    }
    

    method getTotalColumns {} {
        return [my jget totalColumns]
    }
    

    method getTotalRows {} {
        return [my jget totalRows]
    }
    

    method getColumnsRemainder {} {
        return [my jget columnsRemainder]
    }
    

    method getRowsRemainder {} {
        return [my jget rowsRemainder]
    }
    

    method getColumnsRemainderHalf {} {
        return [my jget columnsRemainderHalf]
    }
    

    method getRowsRemainderHalf {} {
        return [my jget rowsRemainderHalf]
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "totalColumns: "
        $stringBuffer appendint [my jget totalColumns]
        $stringBuffer append " totalRows: "
        $stringBuffer appendint [my jget totalRows]
        $stringBuffer append " columnsRemainder: "
        $stringBuffer appendint [my jget columnsRemainder]
        $stringBuffer append " rowsRemainder: "
        $stringBuffer appendint [my jget rowsRemainder]
        $stringBuffer append " columnsRemainderHalf: "
        $stringBuffer appendint [my jget columnsRemainderHalf]
        $stringBuffer append " rowsRemainderHalf: "
        $stringBuffer appendint [my jget rowsRemainderHalf]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonLocationHelper} ::TouchButtonLocationHelper

namespace eval ::TouchButtonLocationHelper {
}


