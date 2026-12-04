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

if {[info object isa class ::MapSelectionGameInputProcessor]} {
    oo::define ::MapSelectionGameInputProcessor superclass ::Processor
} else {
oo::class create ::MapSelectionGameInputProcessor {
    superclass ::Processor
}
}

oo::define ::MapSelectionGameInputProcessor {
    method initFields_MapSelectionGameInputProcessor {} {
        my jset logUtil {}
        my jset gameCanvas {}
        my jset raceTrackGeographicMapInterfaceFactoryInterface {}
        my jset preGameSelectorPaintable {}
        my jset inputTimeHelper {}
        my jset playerGameInput {}
        my jset lockedIndex 0
        my jset abRunnable {}
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        my jset inputTimeHelper [::TimeDelayHelper new 650]
        
        
        my jset abRunnable [::MapSelectionGameInputProcessor_MapSelectionRunnable new [self]]
        return
    }
    

    constructor {gameCanvas raceTrackGeographicMapInterfaceFactoryInterface mapSelectorPaintable lockedIndex} {
        next
        my initFields_MapSelectionGameInputProcessor
        my jset gameCanvas $gameCanvas
        my jset raceTrackGeographicMapInterfaceFactoryInterface $raceTrackGeographicMapInterfaceFactoryInterface
        my jset preGameSelectorPaintable $mapSelectorPaintable
        my jset playerGameInput [::GameInputProcessorComposite new "Map Selection" [self]]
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
                    [[my jget preGameSelectorPaintable] getPreGameSelectionForm] processInputKey $key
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
            $list clear
        }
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

namespace eval ::MapSelectionGameInputProcessor {
}

if {[info object isa class ::MapSelectionGameInputProcessor_MapSelectionRunnable]} {
    oo::define ::MapSelectionGameInputProcessor_MapSelectionRunnable superclass ::ABRunnable
} else {
oo::class create ::MapSelectionGameInputProcessor_MapSelectionRunnable {
    superclass ::ABRunnable
}
}

oo::define ::MapSelectionGameInputProcessor_MapSelectionRunnable {
    method initFields_MapSelectionGameInputProcessor_MapSelectionRunnable {} {
        my jset inputProcessor {}
            
        return
    }
        

        constructor {inputProcessor} {
        next
        my initFields_MapSelectionGameInputProcessor_MapSelectionRunnable
            my jset inputProcessor $inputProcessor
        }
        

        method run {} {
            try {
                my setRunning true
                [::SecondaryPlayerQueueFactory::getInstance] add [::SelectSound::getInstance]
                set track [expr {[[[[my jget inputProcessor] jget preGameSelectorPaintable] getPreGameSelectionForm] getSelectedIndex] + 1}]
                set wave [[[my jget inputProcessor] jget raceTrackGeographicMapInterfaceFactoryInterface] getFirstWaveWithTrack $track]
                [[[[my jget inputProcessor] jget gameCanvas] getLayerManager] getGameInfo] setCurrentLevel $wave
                [[my jget inputProcessor] jget gameCanvas] buildGameInit false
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

namespace eval ::MapSelectionGameInputProcessor_MapSelectionRunnable {
}


