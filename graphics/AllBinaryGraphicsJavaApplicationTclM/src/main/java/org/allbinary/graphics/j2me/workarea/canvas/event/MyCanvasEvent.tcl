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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::EventObject}

if {[info object isa class ::MyCanvasEvent]} {
    oo::define ::MyCanvasEvent superclass ::EventObject
} else {
oo::class create ::MyCanvasEvent {
    superclass ::EventObject
}
}

oo::define ::MyCanvasEvent {
    method initDefaults_MyCanvasEvent {} {
    }
    method initFields_MyCanvasEvent {} {
        return
    }
    
    constructor {source} {
        next $source
    }
    

    method getSource {} {
        return [my [jsupermethod [self class] getSource]]
    }
    

    method toString {} {
        return [my [jsupermethod [self class] toString]]
    }
    

    method getCommand {} {
        set myEventSource [my getSource]
        return [$myEventSource getCommand]
    }
    

    method getTreeNode {} {
        set myEventSource [my getSource]
        return [$myEventSource getTreeNode]
    }
    

    method getAngle {} {
        set myEventSource [my getSource]
        return [$myEventSource getAngle]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent} ::MyCanvasEvent

namespace eval ::MyCanvasEvent {
}


