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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::HighScoresPaintable]} {
    oo::define ::HighScoresPaintable superclass ::Paintable
} else {
oo::class create ::HighScoresPaintable {
    superclass ::Paintable
}
}

oo::define ::HighScoresPaintable {
    method initDefaults_HighScoresPaintable {} {
        my variable displayInfoSingleton myFontProcessor basicColor highScores anchor charHeight
        set displayInfoSingleton {}
        set myFontProcessor {}
        set basicColor {}
        set highScores {}
        set anchor 0
        set charHeight 0
    }
    method initFields_HighScoresPaintable {} {
        my jset displayInfoSingleton [::DisplayInfoSingleton::getInstance]
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset basicColor [[::BasicColorFactory::getInstance] jget WHITE]
        my jset highScores [::NullHighScoresSingletonFactory::getInstance]
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        
        return
    }
    
    constructor {} {
        my initDefaults_HighScoresPaintable
        next
        my initFields_HighScoresPaintable
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset charHeight [$font getHeight]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method onEvent {eventObject} {
        set colorChangeEvent $eventObject
        my jset basicColor [$colorChangeEvent getBasicColorP]
    }
    

    method paint {graphics} {
        my variable displayInfoSingleton highScores anchor
        [my jget myFontProcessor] process $graphics
        set width [$displayInfoSingleton getLastWidth]
        set height [$displayInfoSingleton getLastHeight]
        $graphics setColor [junbox [my getBasicColorP] intValue]
        set heading [$highScores getHeading]
        set topScoresWidth [expr {[[$graphics getFont] stringWidth $heading] >> 1}]
        set charHeight [my jget charHeight]
        $graphics drawString $heading [jint [expr {[expr {$width >> 1}] - $topScoresWidth}]] $charHeight $anchor
        $graphics drawString [$highScores getColumnOneHeading] 10 [jint [expr {$charHeight * 3}]] $anchor
        set columnTwoHeading [$highScores getColumnTwoHeading]
        set columnTwoHeadingWidth [[$graphics getFont] stringWidth $columnTwoHeading]
        $graphics drawString $columnTwoHeading [jint [expr {[jint [expr {$width - 10}]] - $columnTwoHeadingWidth}]] [jint [expr {$charHeight * 3}]] $anchor
        set index 4
        set largestSecondColumnWidth $columnTwoHeadingWidth
        set list [$highScores getList]
        set size [$list size]
        set vectorIndex 0
        set highScore {}
        while {[expr {[expr {$vectorIndex < $size}] && [expr {[jint [expr {$charHeight * $index}]] < [jint [expr {$height - [jint [expr {$charHeight * 2}]]}]]}]}]} {
            set highScore [[$list jget objectArray] get $vectorIndex]
            set nextScoreWidth [[$graphics getFont] stringWidth [$highScore getScoreString]]
            if {[expr {$nextScoreWidth > $largestSecondColumnWidth}]} {
                set largestSecondColumnWidth $nextScoreWidth
            }
            jpostincr vectorIndex 1
        }
        set vectorIndex 0
        while {[expr {[expr {$vectorIndex < $size}] && [expr {[jint [expr {$charHeight * $index}]] < [jint [expr {$height - [jint [expr {$charHeight * 2}]]}]]}]}]} {
            set highScore [[$list jget objectArray] get $vectorIndex]
            $graphics drawString [$highScore getName] 10 [jint [expr {$charHeight * $index}]] $anchor
            $graphics drawString [$highScore getScoreString] [jint [expr {[jint [expr {$width - 10}]] - $largestSecondColumnWidth}]] [jint [expr {$charHeight * $index}]] $anchor
            jpostincr index 1
            jpostincr vectorIndex 1
        }
    }
    

    method setBasicColorP {basicColor} {
        my jset basicColor $basicColor
    }
    

    method getBasicColorP {} {
        return [my jget basicColor]
    }
    

    method setHighScores {highScores} {
        my jset highScores $highScores
    }
}
jregisterclass {org.allbinary.game.score.HighScoresPaintable} ::HighScoresPaintable {::ColorChangeListener ::UpdateMyFontInterface}

namespace eval ::HighScoresPaintable {
}


