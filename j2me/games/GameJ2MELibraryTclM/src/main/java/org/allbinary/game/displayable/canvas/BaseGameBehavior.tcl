# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DemoGameBehavior}

if {[info object isa class ::BaseGameBehavior]} {
    oo::define ::BaseGameBehavior superclass ::DemoGameBehavior
} else {
oo::class create ::BaseGameBehavior {
    superclass ::DemoGameBehavior
}
}

oo::define ::BaseGameBehavior {
    method initDefaults_BaseGameBehavior {} {
    }
    method initFields_BaseGameBehavior {} {
        return
    }

    constructor {} {
        my initDefaults_BaseGameBehavior
        next
        my initFields_BaseGameBehavior
    }
    
    
    method init {args} {
        if {[llength $args] == 0} {
        set gameAdState [[::GameAdStateFactory::getInstance] getCurrentInstance]
        $gameAdState playingAdState
            return
        }
        return [next {*}$args]
    }
    
    method pause {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryGameCanvas
        set features [::Features::getInstance]
        if {[$features isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL_AS_GAME_THREAD]]} {
            set currentDisplayableFactory [::CurrentDisplayableFactory::getInstance]
            $currentDisplayableFactory setRunnable [$allBinaryGameCanvas jget gamePauseRunnable]
        }
            return
        }
        return [next {*}$args]
    }
    
    method unPause {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryGameCanvas
        if {[[::Features::getInstance] isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL_AS_GAME_THREAD]]} {
            set currentDisplayableFactory [::CurrentDisplayableFactory::getInstance]
            $currentDisplayableFactory setRunnable [$allBinaryGameCanvas jget gameRunnable]
            $currentDisplayableFactory setDisplayable $allBinaryGameCanvas
        }
            return
        }
        return [next {*}$args]
    }
    
    method updateTouch {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryGameCanvas
        $allBinaryGameCanvas updateTouch2
            return
        }
        return [next {*}$args]
    }
    
    method updateScreenButtonPaintable {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryGameCanvas
        $allBinaryGameCanvas updateScreenButtonPaintable2
            return
        }
        return [next {*}$args]
    }
    

    method setGameState {allBinaryGameCanvas} {
        $allBinaryGameCanvas updateGameState
    }
    
    method removeAllGameKeyInputListeners {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryGameCanvas
        $allBinaryGameCanvas removeAllGameKeyInputListeners2
            return
        }
        return [next {*}$args]
    }
    
    method updateEndGameProcessor {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryGameCanvas
        $allBinaryGameCanvas updateEndGameProcessor2
            return
        }
        return [next {*}$args]
    }
    

    method buildGame {allBinaryGameCanvas} {
        $allBinaryGameCanvas buildGame2
    }
    
    method run {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryGameCanvas
        $allBinaryGameCanvas run2
            return
        }
        return [next {*}$args]
    }
    
    method setHighScore {args} {
        if {[llength $args] == 6} {
            lassign $args abeClientInformation allBinaryGameCanvas name score autoSubmit isLast
        $allBinaryGameCanvas setHighScore2 $abeClientInformation $name $score $autoSubmit $isLast
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.BaseGameBehavior} ::BaseGameBehavior

namespace eval ::BaseGameBehavior {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::BaseGameBehavior new]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::BaseGameBehavior::staticGet_instanceC]
    }
}


