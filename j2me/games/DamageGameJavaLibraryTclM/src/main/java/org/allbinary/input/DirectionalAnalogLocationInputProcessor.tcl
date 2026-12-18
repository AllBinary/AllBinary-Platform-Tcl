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
# package org.allbinary.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AnalogLocationInputProcessor}

if {[info object isa class ::DirectionalAnalogLocationInputProcessor]} {
    oo::define ::DirectionalAnalogLocationInputProcessor superclass ::AnalogLocationInputProcessor
} else {
oo::class create ::DirectionalAnalogLocationInputProcessor {
    superclass ::AnalogLocationInputProcessor
}
}

oo::define ::DirectionalAnalogLocationInputProcessor {
    method initDefaults_DirectionalAnalogLocationInputProcessor {} {
        my variable logUtil inputProcessorArray gameKeyFactory leftGameKeyEvent rightGameKeyEvent upGameKeyEvent downGameKeyEvent leftTriggerGameKeyEvent rightTriggerGameKeyEvent
        set logUtil {}
        set inputProcessorArray {}
        set gameKeyFactory {}
        set leftGameKeyEvent {}
        set rightGameKeyEvent {}
        set upGameKeyEvent {}
        set downGameKeyEvent {}
        set leftTriggerGameKeyEvent {}
        set rightTriggerGameKeyEvent {}
    }
    method initFields_DirectionalAnalogLocationInputProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        
        my jset gameKeyFactory [::GameKeyFactory::getInstance]
        my jset leftGameKeyEvent [::GameKeyEvent::staticGet_NONE]
        my jset rightGameKeyEvent [::GameKeyEvent::staticGet_NONE]
        my jset upGameKeyEvent [::GameKeyEvent::staticGet_NONE]
        my jset downGameKeyEvent [::GameKeyEvent::staticGet_NONE]
        my jset leftTriggerGameKeyEvent [::GameKeyEvent::staticGet_NONE]
        my jset rightTriggerGameKeyEvent [::GameKeyEvent::staticGet_NONE]
        return
    }
    
    constructor {inputProcessorArray} {
        my initDefaults_DirectionalAnalogLocationInputProcessor
        next
        my initFields_DirectionalAnalogLocationInputProcessor
        my jset inputProcessorArray $inputProcessorArray
        try {
            my jset leftGameKeyEvent [[::GameKeyEventFactory::getInstance] getInstanceForInput [self] [[my jget gameKeyFactory] jget LEFT]]
            my jset rightGameKeyEvent [[::GameKeyEventFactory::getInstance] getInstanceForInput [self] [[my jget gameKeyFactory] jget RIGHT]]
            my jset upGameKeyEvent [[::GameKeyEventFactory::getInstance] getInstanceForInput [self] [[my jget gameKeyFactory] jget UP]]
            my jset downGameKeyEvent [[::GameKeyEventFactory::getInstance] getInstanceForInput [self] [[my jget gameKeyFactory] jget DOWN]]
            my jset leftTriggerGameKeyEvent [[::GameKeyEventFactory::getInstance] getInstanceForInput [self] [[my jget gameKeyFactory] jget KEY_NUM0]]
            my jset rightTriggerGameKeyEvent [[::GameKeyEventFactory::getInstance] getInstanceForInput [self] [[my jget gameKeyFactory] jget KEY_NUM5]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget CONSTRUCTOR] $e
        }
    }
    
    method process {args} {
        if {[llength $args] == 2} {
            lassign $args allbinaryLayerManager analogLocationInput
        my variable inputProcessorArray leftGameKeyEvent rightGameKeyEvent upGameKeyEvent downGameKeyEvent leftTriggerGameKeyEvent rightTriggerGameKeyEvent
        try {
            set customGPoint {}
            set customGPoint [$analogLocationInput getCustomGPoint]
            set x [$customGPoint getX]
            set y [$customGPoint getY]
            set leftTrigger [$analogLocationInput getLeftTrigger]
            set rightTrigger [$analogLocationInput getRightTrigger]
            if {[expr {$x < 0}]} {
                [$inputProcessorArray get [$leftGameKeyEvent getKey]] processAnalog $allbinaryLayerManager $leftGameKeyEvent $x
            } elseif {[expr {$x > 0}]} {
                [$inputProcessorArray get [$rightGameKeyEvent getKey]] processAnalog $allbinaryLayerManager $rightGameKeyEvent $x
            }
            if {[expr {$y < 0}]} {
                [$inputProcessorArray get [$downGameKeyEvent getKey]] processAnalog $allbinaryLayerManager $downGameKeyEvent $y
            } elseif {[expr {$y > 0}]} {
                [$inputProcessorArray get [$upGameKeyEvent getKey]] processAnalog $allbinaryLayerManager $upGameKeyEvent $y
            }
            if {[expr {$leftTrigger > 0}]} {
                [$inputProcessorArray get [$leftTriggerGameKeyEvent getKey]] processAnalog $allbinaryLayerManager $leftTriggerGameKeyEvent $leftTrigger
            }
            if {[expr {$rightTrigger > 0}]} {
                [$inputProcessorArray get [$rightTriggerGameKeyEvent getKey]] processAnalog $allbinaryLayerManager $rightTriggerGameKeyEvent $rightTrigger
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put "Unable to process analog input" [self] [$commonStrings jget PROCESS] $e
        }
            return
        }
        return [next {*}$args]
    }
    

    method getSourceId {} {
        return 0
    }
}
jregisterclass {org.allbinary.input.DirectionalAnalogLocationInputProcessor} ::DirectionalAnalogLocationInputProcessor {::GameKeyEventSourceInterface}

namespace eval ::DirectionalAnalogLocationInputProcessor {
}


