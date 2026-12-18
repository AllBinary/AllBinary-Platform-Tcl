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
# package org.allbinary.graphics.j2me.workarea.canvas.event

if {[info object isa class ::MyCanvasEventSource]} {
    oo::define ::MyCanvasEventSource superclass ::JObject
} else {
oo::class create ::MyCanvasEventSource {
    superclass ::JObject
}
}

oo::define ::MyCanvasEventSource {
    method initDefaults_MyCanvasEventSource {} {
        my variable command treeNode angle
        set command {}
        set treeNode {}
        set angle 0.0
    }
    method initFields_MyCanvasEventSource {} {
        
        
        my jset angle 0.0
        return
    }
    
    constructor {args} {
        my initDefaults_MyCanvasEventSource
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs command treeNode
                lappend jctorCalls [list jctor_MyCanvasEventSource_1 {*}$jctorArgs]
                next 
                my initFields_MyCanvasEventSource
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs command angle treeNode
                lappend jctorCalls [list jctor_MyCanvasEventSource_2 {*}$jctorArgs]
                next 
                my initFields_MyCanvasEventSource
                break
            }
            ::error "No matching MyCanvasEventSource constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_MyCanvasEventSource_1 {command treeNode} {
        my jset command $command
        my jset treeNode $treeNode
    }
    
    method jctor_MyCanvasEventSource_2 {command angle treeNode} {
        my jset command $command
        my jset treeNode $treeNode
        my setAngle $angle
    }
    

    method getCommand {} {
        return [my jget command]
    }
    

    method getTreeNode {} {
        return [my jget treeNode]
    }
    

    method getAngle {} {
        return [my jget angle]
    }
    

    method setAngle {angle} {
        my jset angle $angle
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource} ::MyCanvasEventSource

namespace eval ::MyCanvasEventSource {
}


