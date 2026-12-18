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
        my variable logUtil gameCanvas raceTrackGeographicMapInterfaceFactoryInterface preGameSelectorPaintable inputTimeHelper playerGameInput lockedIndex abRunnable
        set logUtil {}
        set gameCanvas {}
        set raceTrackGeographicMapInterfaceFactoryInterface {}
        set preGameSelectorPaintable {}
        set inputTimeHelper {}
        set playerGameInput {}
        set lockedIndex 0
        set abRunnable {}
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
        my variable preGameSelectorPaintable abRunnable
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set anyType [$list get $index]
            set key [::GameKeyEventUtil::getKey $anyType]
            if {[expr {[expr {[expr {[expr {$key == [::Canvas::staticGet_LEFT]}] || [expr {$key == [::Canvas::staticGet_RIGHT]}]}] || [expr {$key == [::Canvas::staticGet_UP]}]}] || [expr {$key == [::Canvas::staticGet_DOWN]}]}]} {
                if {[[my jget inputTimeHelper] isTimeTNT]} {
                    [::SecondaryPlayerQueueFactory::getInstance] add [::SelectSound::getInstance]
                    [$preGameSelectorPaintable getPreGameSelectionForm] processInputKey $key
                    break
                }
            } elseif {[expr {$key == [::Canvas::staticGet_KEY_NUM0]}]} {
                set selectedIndex [[$preGameSelectorPaintable getPreGameSelectionForm] getSelectedIndex]
                if {[expr {[expr {$selectedIndex < [my jget lockedIndex]}] || [expr {![[::LockedUtil::getInstance] isLocked]}]}]} {
                    if {[expr {![$abRunnable isRunning]}]} {
                        $abRunnable setRunning true
                        [::ThreadObjectUtil::getInstance] processThread $abRunnable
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
        my variable jouter inputProcessor
        set jouter {}
        set inputProcessor {}
    }
    method initFields_MapSelectionGameInputProcessor_MapSelectionRunnable {} {
            
            
        return
    }
        
    constructor {jouter inputProcessor} {
        my initDefaults_MapSelectionGameInputProcessor_MapSelectionRunnable
        next
            my jset jouter $jouter
            my jset inputProcessor $inputProcessor
        }
        
        method run {args} {
        if {[llength $args] == 0} {
        my variable inputProcessor
            try {
                my setRunning true
                [::SecondaryPlayerQueueFactory::getInstance] add [::SelectSound::getInstance]
                set track [jint [expr {[[[$inputProcessor jget preGameSelectorPaintable] getPreGameSelectionForm] getSelectedIndex] + 1}]]
                set wave [[$inputProcessor jget raceTrackGeographicMapInterfaceFactoryInterface] getFirstWaveWithTrack $track]
                [[[$inputProcessor jget gameCanvas] getLayerManager] getGameInfo] setCurrentLevel $wave
                [$inputProcessor jget gameCanvas] buildGameInit false
                [::GameKeyEventHandler::getInstance] removeListener [$inputProcessor getPlayerGameInput]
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


