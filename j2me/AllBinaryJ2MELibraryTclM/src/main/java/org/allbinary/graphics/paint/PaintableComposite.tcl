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
# package org.allbinary.graphics.paint
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::PaintableComposite]} {
    oo::define ::PaintableComposite superclass ::Paintable
} else {
oo::class create ::PaintableComposite {
    superclass ::Paintable
}
}

oo::define ::PaintableComposite {
    method initDefaults_PaintableComposite {} {
        my variable paintableArray
        set paintableArray {}
    }
    method initFields_PaintableComposite {} {
        
        return
    }
    
    constructor {paintableArray} {
        my initDefaults_PaintableComposite
        next
        my jset paintableArray $paintableArray
    }
    

    method paint {graphics} {
        my variable paintableArray
        for {set index [jint [expr {[$paintableArray length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [$paintableArray get $index] paint $graphics
        }
    }
    

    method paintThreed {graphics} {
        my variable paintableArray
        for {set index [jint [expr {[$paintableArray length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [$paintableArray get $index] paintThreed $graphics
        }
    }
}
jregisterclass {org.allbinary.graphics.paint.PaintableComposite} ::PaintableComposite

namespace eval ::PaintableComposite {
}


