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
# package org.allbinary.game.ag.layer.hud.basic.score
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Scoreable}

if {[info object isa class ::ScoreableAddOnlyForHud]} {
    oo::define ::ScoreableAddOnlyForHud superclass ::Scoreable
} else {
oo::class create ::ScoreableAddOnlyForHud {
    superclass ::Scoreable
}
}

oo::define ::ScoreableAddOnlyForHud {
    method initDefaults_ScoreableAddOnlyForHud {} {
        my jset scoreHudWidget {}
    }
    method initFields_ScoreableAddOnlyForHud {} {
        
        return
    }
    
    constructor {scoreVectorGraphic} {
        my initDefaults_ScoreableAddOnlyForHud
        next 0
        my initFields_ScoreableAddOnlyForHud
        my jset scoreHudWidget $scoreVectorGraphic
        [my getScoreHudWidget] set 0
    }
    

    method removePoints {points} {
    }
    

    method addPoints {points} {
        my [jsupermethod [self class] addPoints] $points
        [my getScoreHudWidget] add $points
    }
    

    method getScoreHudWidget {} {
        return [my jget scoreHudWidget]
    }
}
jregisterclass {org.allbinary.game.ag.layer.hud.basic.score.ScoreableAddOnlyForHud} ::ScoreableAddOnlyForHud

namespace eval ::ScoreableAddOnlyForHud {
}


