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
    method initDefaults_PreGameSelectionGameInputProcessor {} {
        my variable logUtil gameCanvas preGameSelectorPaintable inputTimeHelper nextGameState playerGameInput lockedIndex abRunnable
        set logUtil {}
        set gameCanvas {}
        set preGameSelectorPaintable {}
        set inputTimeHelper {}
        set nextGameState {}
        set playerGameInput {}
        set lockedIndex 0
        set abRunnable {}
    }
    method initFields_PreGameSelectionGameInputProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        my jset inputTimeHelper [::TimeDelayHelper new 650]
        
        
        
        my jset abRunnable [::PreGameSelectionGameInputProcessor_PreGameSelectionRunnable new [self] [self]]
        return
    }
    
    constructor {gameCanvas preGameSelectorPaintable nextGameState lockedIndex} {
        my initDefaults_PreGameSelectionGameInputProcessor
        next
        my initFields_PreGameSelectionGameInputProcessor
        my jset gameCanvas $gameCanvas
        my jset preGameSelectorPaintable $preGameSelectorPaintable
        my jset nextGameState $nextGameState
        my jset playerGameInput [::GameInputProcessorComposite new "Pre Game Selection" [self]]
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
        my variable abRunnable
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
                    if {[expr {![$abRunnable isRunning]}]} {
                        $abRunnable setRunning true
                        [::ThreadObjectUtil::getInstance] processThread $abRunnable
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
        return [jstr [self]]
    }
    

    method getPlayerGameInput {} {
        return [my jget playerGameInput]
    }
}
jregisterclass {org.allbinary.game.input.PreGameSelectionGameInputProcessor} ::PreGameSelectionGameInputProcessor {::GameInputProcessorInterface ::PlayerGameInputCompositeInterface}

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
    method initDefaults_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable {} {
        my variable jouter inputProcessor
        set jouter {}
        set inputProcessor {}
    }
    method initFields_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable {} {
            
            
        return
    }
        
    constructor {jouter inputProcessor} {
        my initDefaults_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable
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
                [$inputProcessor jget gameCanvas] setGameState [$inputProcessor jget nextGameState]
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
jregisterclass {org.allbinary.game.input.PreGameSelectionGameInputProcessor_PreGameSelectionRunnable} ::PreGameSelectionGameInputProcessor_PreGameSelectionRunnable

namespace eval ::PreGameSelectionGameInputProcessor_PreGameSelectionRunnable {
}


