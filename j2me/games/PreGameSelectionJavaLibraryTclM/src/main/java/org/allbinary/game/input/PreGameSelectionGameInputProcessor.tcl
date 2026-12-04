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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Processor ::ABRunnable}

if {[info object isa class ::PreGameSelectionGameInputProcessor]} {
    oo::define ::PreGameSelectionGameInputProcessor superclass ::Processor
} else {
oo::class create ::PreGameSelectionGameInputProcessor {
    superclass ::Processor
}
}

oo::define ::PreGameSelectionGameInputProcessor {
    method initFields_PreGameSelectionGameInputProcessor {} {
        my jset logUtil {}
        my jset gameCanvas {}
        my jset preGameSelectorPaintable {}
        my jset inputTimeHelper {}
        my jset nextGameState {}
        my jset playerGameInput {}
        my jset lockedIndex 0
        my jset abRunnable {}
        my jset logUtil [::LogUtil::getInstance]
        
        
        my jset inputTimeHelper [::TimeDelayHelper new 650]
        
        
        
        my jset abRunnable [::PreGameSelectionGameInputProcessor_PreGameSelectionRunnable new [self]]
        return
    }
    

    constructor {gameCanvas preGameSelectorPaintable nextGameState lockedIndex} {
        next
        my initFields_PreGameSelectionGameInputProcessor
        my jset gameCanvas $gameCanvas
        my jset preGameSelectorPaintable $preGameSelectorPaintable
        my jset nextGameState $nextGameState
        my jset playerGameInput [::GameInputProcessorComposite new "Pre Game Selection" [self]]
        my jset lockedIndex $lockedIndex
    }
    

    method process {} {
        [my getPlayerGameInput] update
    }
    

    method onInput {list} {
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set anyType [$list get $index]
            set key [::GameKeyEventUtil::getKey $anyType]
            if {[expr {[expr {[expr {[expr {$key == [::Canvas::staticGet_LEFT]}] || [expr {$key == [::Canvas::staticGet_RIGHT]}]}] || [expr {$key == [::Canvas::staticGet_UP]}]}] || [expr {$key == [::Canvas::staticGet_DOWN]}]}]} {
                if {[[my jget inputTimeHelper] isTimeTNT]} {
                    [::SecondaryPlayerQueueFactory::getInstance] add [::SelectSound::getInstance]
                    [[my getPreGameSelectorPaintable] getPreGameSelectionForm] processInputKey $key
                    break
                }
            } elseif {[expr {$key == [::Canvas::staticGet_KEY_NUM0]}]} {
                set selectedIndex [[[my jget preGameSelectorPaintable] getPreGameSelectionForm] getSelectedIndex]
                if {[expr {[expr {$selectedIndex < [my jget lockedIndex]}] || [expr {![[::LockedUtil::getInstance] isLocked]}]}]} {
                    if {[expr {![[my jget abRunnable] isRunning]}]} {
                        [my jget abRunnable] setRunning true
                        [::ThreadObjectUtil::getInstance] processThread [my jget abRunnable]
                    }
                    break
                } else {
                    [::LockedFeatureNotificationUtil::getInstance] fire
                }
            }
        }
        $list clear
    }
    

    method getPreGameSelectorPaintable {} {
        return [my jget preGameSelectorPaintable]
    }
    

    method processInput {layerManager} {
    }
    

    method initInputProcessors {} {
    }
    

    method getName {} {
        return [my toString]
    }
    

    method getPlayerGameInput {} {
        return [my jget playerGameInput]
    }
}

namespace eval ::PreGameSelectionGameInputProcessor {
}

if {[info object isa class ::PreGameSelectionGameInputProcessor_PreGameSelectionRunnable]} {
    oo::define ::PreGameSelectionGameInputProcessor_PreGameSelectionRunnable superclass ::ABRunnable
} else {
oo::class create ::PreGameSelectionGameInputProcessor_PreGameSelectionRunnable {
    superclass ::ABRunnable
}
}

oo::define ::PreGameSelectionGameInputProcessor_PreGameSelectionRunnable {
    method initFields_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable {} {
        my jset inputProcessor {}
            
        return
    }
        

        constructor {inputProcessor} {
        next
        my initFields_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable
            my jset inputProcessor $inputProcessor
        }
        

        method run {} {
            try {
                my setRunning true
                [::SecondaryPlayerQueueFactory::getInstance] add [::SelectSound::getInstance]
                [[my jget inputProcessor] jget gameCanvas] setGameState [[my jget inputProcessor] jget nextGameState]
                [::GameKeyEventHandler::getInstance] removeListener [[my jget inputProcessor] getPlayerGameInput]
                my setRunning false
            } on error {e} {
                my setRunning false
                set logUtil [::LogUtil::getInstance]
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            }
        }
}

namespace eval ::PreGameSelectionGameInputProcessor_PreGameSelectionRunnable {
}


