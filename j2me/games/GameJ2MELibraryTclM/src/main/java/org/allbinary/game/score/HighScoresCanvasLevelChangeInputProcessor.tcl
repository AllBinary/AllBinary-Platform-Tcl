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
# package org.allbinary.game.score
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HighScoresCanvasInputProcessor}

if {[info object isa class ::HighScoresCanvasLevelChangeInputProcessor]} {
    oo::define ::HighScoresCanvasLevelChangeInputProcessor superclass ::HighScoresCanvasInputProcessor
} else {
oo::class create ::HighScoresCanvasLevelChangeInputProcessor {
    superclass ::HighScoresCanvasInputProcessor
}
}

oo::define ::HighScoresCanvasLevelChangeInputProcessor {
    method initDefaults_HighScoresCanvasLevelChangeInputProcessor {} {
        my variable displayInfoSingleton INSTRUCTIONS myFontProcessor anchor fontHeight
        set displayInfoSingleton {}
        set INSTRUCTIONS {}
        set myFontProcessor {}
        set anchor 0
        set fontHeight 0
    }
    method initFields_HighScoresCanvasLevelChangeInputProcessor {} {
        my jset displayInfoSingleton [::DisplayInfoSingleton::getInstance]
        my jset INSTRUCTIONS "(Right = Next Track, Left = Previous Track)"
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        my jset fontHeight 0
        return
    }
    
    constructor {highScoresCanvas} {
        my initDefaults_HighScoresCanvasLevelChangeInputProcessor
        next $highScoresCanvas
        my initFields_HighScoresCanvasLevelChangeInputProcessor
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset fontHeight [$font getHeight]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method open {} {
        [::GameKeyEventHandler::getInstance] addListener [self]
    }
    

    method close {} {
        [::GameKeyEventHandler::getInstance] removeListener [self]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        set list [my getGameKeyEventList]
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set anyType [[$list jget objectArray] get $index]
            set key [::GameKeyEventUtil::getKey $anyType]
            if {[expr {$key == [::Canvas::staticGet_RIGHT]}]} {
                [[my getHighScoresCanvas] getGameInfo] nextGameLevel
            } elseif {[expr {$key == [::Canvas::staticGet_LEFT]}]} {
                [[my getHighScoresCanvas] getGameInfo] previousGameLevel
            }
            [my getHighScoresCanvas] executeUpdate
        }
        $list clear
            return
        }
        return [next {*}$args]
    }
    

    method paint {graphics} {
        my variable INSTRUCTIONS
        [my jget myFontProcessor] process $graphics
        set width [[my jget displayInfoSingleton] getLastWidth]
        set topScoresWidth [expr {[[$graphics getFont] stringWidth $INSTRUCTIONS] >> 1}]
        $graphics drawString $INSTRUCTIONS [jint [expr {[expr {$width >> 1}] - $topScoresWidth}]] [jint [expr {[my jget fontHeight] * 2}]] [my jget anchor]
    }
}
jregisterclass {org.allbinary.game.score.HighScoresCanvasLevelChangeInputProcessor} ::HighScoresCanvasLevelChangeInputProcessor {::UpdateMyFontInterface}

namespace eval ::HighScoresCanvasLevelChangeInputProcessor {
}


