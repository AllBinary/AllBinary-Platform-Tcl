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
    method initDefaults_MapSelectionGameInputProcessor {} {
        my jset logUtil {}
        my jset gameCanvas {}
        my jset raceTrackGeographicMapInterfaceFactoryInterface {}
        my jset preGameSelectorPaintable {}
        my jset inputTimeHelper {}
        my jset playerGameInput {}
        my jset lockedIndex 0
        my jset abRunnable {}
    }
    method initFields_MapSelectionGameInputProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        my jset inputTimeHelper [::TimeDelayHelper new 650]
        
        
        my jset abRunnable [::MapSelectionGameInputProcessor_MapSelectionRunnable new [self] [self]]
        return
    }
    
    constructor {gameCanvas raceTrackGeographicMapInterfaceFactoryInterface mapSelectorPaintable lockedIndex} {
        my initDefaults_MapSelectionGameInputProcessor
        next
        my initFields_MapSelectionGameInputProcessor
        my jset gameCanvas $gameCanvas
        my jset raceTrackGeographicMapInterfaceFactoryInterface $raceTrackGeographicMapInterfaceFactoryInterface
        my jset preGameSelectorPaintable $mapSelectorPaintable
        my jset playerGameInput [::GameInputProcessorComposite new "Map Selection" [self]]
        my jset lockedIndex $lockedIndex
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        [my getPlayerGameInput] update
            return
        }
        return [next {*}$args]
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
        return [jstr [self]]
    }
    

    method getPlayerGameInput {} {
        return [my jget playerGameInput]
    }
}
jregisterclass {org.allbinary.game.input.MapSelectionGameInputProcessor} ::MapSelectionGameInputProcessor {::GameInputProcessorInterface ::PlayerGameInputCompositeInterface}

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
    method initDefaults_MapSelectionGameInputProcessor_MapSelectionRunnable {} {
        my jset jouter {}
        my jset inputProcessor {}
    }
    method initFields_MapSelectionGameInputProcessor_MapSelectionRunnable {} {
            
            
        return
    }
        
    constructor {jouter inputProcessor} {
        my initDefaults_MapSelectionGameInputProcessor_MapSelectionRunnable
        next
        my initFields_MapSelectionGameInputProcessor_MapSelectionRunnable
            my jset jouter $jouter
            my jset inputProcessor $inputProcessor
        }
        
        method run {args} {
        if {[llength $args] == 0} {
            try {
                my setRunning true
                [::SecondaryPlayerQueueFactory::getInstance] add [::SelectSound::getInstance]
                set track [jint [expr {[[[[my jget inputProcessor] jget preGameSelectorPaintable] getPreGameSelectionForm] getSelectedIndex] + 1}]]
                set wave [[[my jget inputProcessor] jget raceTrackGeographicMapInterfaceFactoryInterface] getFirstWaveWithTrack $track]
                [[[[my jget inputProcessor] jget gameCanvas] getLayerManager] getGameInfo] setCurrentLevel $wave
                [[my jget inputProcessor] jget gameCanvas] buildGameInit false
                [::GameKeyEventHandler::getInstance] removeListener [[my jget inputProcessor] getPlayerGameInput]
                my setRunning false
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                my setRunning false
                set logUtil [::LogUtil::getInstance]
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.input.MapSelectionGameInputProcessor_MapSelectionRunnable} ::MapSelectionGameInputProcessor_MapSelectionRunnable

namespace eval ::MapSelectionGameInputProcessor_MapSelectionRunnable {
}


