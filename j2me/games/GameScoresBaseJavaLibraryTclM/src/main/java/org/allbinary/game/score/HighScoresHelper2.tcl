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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HighScoresHelperBase}

if {[info object isa class ::HighScoresHelper2]} {
    oo::define ::HighScoresHelper2 superclass ::HighScoresHelperBase
} else {
oo::class create ::HighScoresHelper2 {
    superclass ::HighScoresHelperBase
}
}

oo::define ::HighScoresHelper2 {
    method initDefaults_HighScoresHelper2 {} {
        my variable circularIndexUtil selectedHighScores
        set circularIndexUtil {}
        set selectedHighScores {}
    }
    method initFields_HighScoresHelper2 {} {
        my jset circularIndexUtil [::CircularIndexUtil::createInstanceAt 0 0]
        my jset selectedHighScores [::NullHighScoresSingletonFactory::getInstance]
        return
    }

    constructor {} {
        my initDefaults_HighScoresHelper2
        next
        my initFields_HighScoresHelper2
    }
    

    method setSelectedHighScores {selectedHighScores} {
        my jset selectedHighScores $selectedHighScores
    }
    

    method getSelectedHighScores {} {
        return [my jget selectedHighScores]
    }
    

    method setHighScoresArray {highScoresArrayP} {
        my [jsupermethod [self class] setHighScoresArray] $highScoresArrayP
        [my jget circularIndexUtil] setSize [[my jget highScoresArrayP] length]
        my selectHighScores
    }
    

    method selectHighScores {} {
        my variable circularIndexUtil
        if {[expr {[[my jget highScoresArrayP] length] == 0}]} {
            my setSelectedHighScores [::NullHighScoresSingletonFactory::getInstance]
            return
        }
        $circularIndexUtil next
        set highScores [[my jget highScoresArrayP] get [$circularIndexUtil getIndex]]
        set index 0
        while {[expr {[expr {[$highScores getTotal] < 1}] && [expr {$index < [[my jget highScoresArrayP] length]}]}]} {
            set highScores [[my jget highScoresArrayP] get [$circularIndexUtil next]]
            jpostincr index 1
        }
        my setSelectedHighScores $highScores
    }
}
jregisterclass {org.allbinary.game.score.HighScoresHelper2} ::HighScoresHelper2

namespace eval ::HighScoresHelper2 {
}


