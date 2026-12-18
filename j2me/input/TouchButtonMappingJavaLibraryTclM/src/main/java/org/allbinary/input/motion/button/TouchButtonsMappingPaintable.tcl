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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::TouchButtonsMappingPaintable]} {
    oo::define ::TouchButtonsMappingPaintable superclass ::Paintable
} else {
oo::class create ::TouchButtonsMappingPaintable {
    superclass ::Paintable
}
}

oo::define ::TouchButtonsMappingPaintable {
    method initDefaults_TouchButtonsMappingPaintable {} {
        my variable logUtil foregroundColor paintableTable touchButtonLocationHelper
        set logUtil {}
        set foregroundColor 0
        set paintableTable {}
        set touchButtonLocationHelper {}
    }
    method initFields_TouchButtonsMappingPaintable {} {
        my jset logUtil [::LogUtil::getInstance]
        
        my jset paintableTable [jarrayof 0 {jarray 0 {}}]
        my jset touchButtonLocationHelper [::TouchButtonLocationHelper new]
        return
    }
    
    constructor {basicColor} {
        my initDefaults_TouchButtonsMappingPaintable
        next
        my initFields_TouchButtonsMappingPaintable
        my jset foregroundColor [junbox $basicColor intValue]
        my init
    }
    
    method init {args} {
        if {[llength $args] == 0} {
        try {
            my jset paintableTable [my createPaintableTable]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "updateRectangle" $e
        }
            return
        }
        return [next {*}$args]
    }
    

    method createPaintableTable {} {
        my variable touchButtonLocationHelper
        set totalColumns [$touchButtonLocationHelper getTotalColumns]
        set totalRows [$touchButtonLocationHelper getTotalRows]
        set paintableTable [jarrayof $totalColumns {jarray $totalRows {}}]
        set cellPositionFactory [::CellPositionFactory::getInstance]
        set commonButtons [::CommonButtons::getInstance]
        for {set index [jint [expr {$totalColumns - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            for {set rowIndex [jint [expr {$totalRows - 1}]]} {[expr {$rowIndex >= 0}]} {jpostincr rowIndex -1} {
                {*}[[my jget paintableTable] rowCommand $index] set $rowIndex [::TouchButton::createButton [[::BasicTouchInputFactory::getInstance] jget NONE] [::TouchButtonBlankResource::getInstance] [$commonButtons jget NORMAL_BUTTON] [$cellPositionFactory getInstanceColRow $index $rowIndex] [$touchButtonLocationHelper getColumnsRemainderHalf] [$touchButtonLocationHelper getRowsRemainderHalf]]
            }
        }
        return $paintableTable
    }
    

    method paint {graphics} {
        my variable touchButtonLocationHelper
        set totalColumns [$touchButtonLocationHelper getTotalColumns]
        set totalRows [$touchButtonLocationHelper getTotalRows]
        for {set index [jint [expr {$totalColumns - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            for {set rowIndex [jint [expr {$totalRows - 1}]]} {[expr {$rowIndex >= 0}]} {jpostincr rowIndex -1} {
                [{*}[[my jget paintableTable] rowCommand $index] get $rowIndex] paint $graphics
            }
        }
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonsMappingPaintable} ::TouchButtonsMappingPaintable

namespace eval ::TouchButtonsMappingPaintable {
}


