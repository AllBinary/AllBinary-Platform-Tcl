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
# package org.allbinary.graphics.j2me.workarea.tools.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::EventObject}

if {[info object isa class ::MyGraphicItemEvent]} {
    oo::define ::MyGraphicItemEvent superclass ::EventObject
} else {
oo::class create ::MyGraphicItemEvent {
    superclass ::EventObject
}
}

oo::define ::MyGraphicItemEvent {
    method initDefaults_MyGraphicItemEvent {} {
    }
    method initFields_MyGraphicItemEvent {} {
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
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent} ::MyGraphicItemEvent

namespace eval ::MyGraphicItemEvent {
}


