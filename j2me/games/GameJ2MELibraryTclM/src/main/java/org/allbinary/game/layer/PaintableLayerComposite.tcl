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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::PaintableLayerComposite]} {
    oo::define ::PaintableLayerComposite superclass ::Paintable
} else {
oo::class create ::PaintableLayerComposite {
    superclass ::Paintable
}
}

oo::define ::PaintableLayerComposite {
    method initDefaults_PaintableLayerComposite {} {
        my variable paintableArray
        set paintableArray {}
    }
    method initFields_PaintableLayerComposite {} {
        
        return
    }
    
    constructor {paintableArray} {
        my initDefaults_PaintableLayerComposite
        next
        my jset paintableArray $paintableArray
    }
    

    method paint {graphics} {
        my variable paintableArray
        for {set index [$paintableArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$paintableArray get $index] paint $graphics
        }
    }
    

    method paintThreed {graphics} {
        my variable paintableArray
        set paintableInterface {}
        for {set index [$paintableArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set paintableInterface [$paintableArray get $index]
            $paintableInterface paintThreed $graphics
        }
    }
}
jregisterclass {org.allbinary.game.layer.PaintableLayerComposite} ::PaintableLayerComposite

namespace eval ::PaintableLayerComposite {
}


