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
# package org.allbinary.game.combat.destroy.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::DestroyedEvent]} {
    oo::define ::DestroyedEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::DestroyedEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::DestroyedEvent {
    method initDefaults_DestroyedEvent {} {
        my variable allBinaryGameCanvas allBinaryLayerInterface
        set allBinaryGameCanvas {}
        set allBinaryLayerInterface {}
    }
    method initFields_DestroyedEvent {} {
        my jset allBinaryGameCanvas [::NullGameCanvas::getInstance]
        my jset allBinaryLayerInterface [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]
        return
    }
    
    constructor {combatGameCanvas} {
        my initDefaults_DestroyedEvent
        next [::DestroyedEventHandler::getInstance]
        my initFields_DestroyedEvent
        my setAllBinaryGameCanvas $combatGameCanvas
    }
    

    method getAllBinaryGameCanvas {} {
        return [my jget allBinaryGameCanvas]
    }
    

    method getLayerInterface {} {
        return [my jget allBinaryLayerInterface]
    }
    

    method setAllBinaryGameCanvas {allBinaryGameCanvas} {
        my jset allBinaryGameCanvas $allBinaryGameCanvas
    }
    

    method setLayerInterfaceForCircularStaticPool {allBinaryLayerInterface} {
        my jset allBinaryLayerInterface $allBinaryLayerInterface
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "DestroyedEvent: \n"
        $stringBuffer append "AllBinaryLayerInterface: "
        $stringBuffer append [jstr [my jget allBinaryLayerInterface]]
        $stringBuffer append "\nAllBinaryGameCanvas: "
        $stringBuffer append [[::StringUtil::getInstance] toString1 [my getAllBinaryGameCanvas]]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.game.combat.destroy.event.DestroyedEvent} ::DestroyedEvent

namespace eval ::DestroyedEvent {
}


