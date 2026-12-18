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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Processor}

if {[info object isa class ::EndGameProcessor]} {
    oo::define ::EndGameProcessor superclass ::Processor
} else {
oo::class create ::EndGameProcessor {
    superclass ::Processor
}
}

oo::define ::EndGameProcessor {
    method initDefaults_EndGameProcessor {} {
        my variable gameStateFactory gameCanvas WAIT
        set gameStateFactory {}
        set gameCanvas {}
        set WAIT 0
    }
    method initFields_EndGameProcessor {} {
        my jset gameStateFactory [::GameStateFactory::getInstance]
        
        my jset WAIT 5000
        return
    }
    
    constructor {gameCanvas} {
        my initDefaults_EndGameProcessor
        next
        my initFields_EndGameProcessor
        my jset gameCanvas $gameCanvas
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        my variable gameStateFactory gameCanvas
        if {[$gameCanvas isHighScoreSubmitted]} {
            if {[[$gameCanvas getGameStateTimeHelper] isElapsedTNT [my jget WAIT]]} {
                if {[expr {[$gameCanvas getGameState] == [$gameStateFactory jget SHOW_END_RESULT_GAME_STATE]}]} {
                    set highScoresBase [$gameCanvas jget highScoresHelper]
                    set highScores [$highScoresBase getSelectedHighScores]
                    if {[expr {$highScores ne [::NullHighScoresSingletonFactory::getInstance]}]} {
                        $highScoresBase selectHighScores
                        [$gameCanvas getRealHighScoresPaintable] setHighScores $highScores
                        $gameCanvas setGameState [$gameStateFactory jget SHOW_HIGH_SCORE_GAME_STATE]
                        $gameCanvas setHighScoresPaintable [$gameCanvas getRealHighScoresPaintable]
                    }
                } elseif {[expr {[$gameCanvas getGameState] == [$gameStateFactory jget SHOW_HIGH_SCORE_GAME_STATE]}]} {
                    $gameCanvas setGameState [$gameStateFactory jget SHOW_END_RESULT_GAME_STATE]
                    $gameCanvas setHighScoresPaintable [::NullPaintable::getInstance]
                }
            }
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.EndGameProcessor} ::EndGameProcessor

namespace eval ::EndGameProcessor {
}


