# Generated Code Do Not Modify
# package org.allbinary.game.midlet

if {[info object isa class ::GameMidletStateFactory]} {
    oo::define ::GameMidletStateFactory superclass ::JObject
} else {
oo::class create ::GameMidletStateFactory {
    superclass ::JObject
}
}

oo::define ::GameMidletStateFactory {
    method initDefaults_GameMidletStateFactory {} {
        my variable logUtil currentGameState
        set logUtil {}
        set currentGameState {}
    }
    method initFields_GameMidletStateFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset currentGameState [[::GameStateFactory::getInstance] jget NO_GAME_STATE]
        return
    }
    
    constructor {} {
        my initDefaults_GameMidletStateFactory
        next
        my initFields_GameMidletStateFactory
    }
    
    

    method getCurrentGameState {} {
        return [my jget currentGameState]
    }
    

    method setCurrentGameState {currentGameState} {
        [my jget logUtil] putF [jstr [[[[::StringMaker new] append [[::CommonLabels::getInstance] jget CURRENT]] append " GameState: "] append [[::StringUtil::getInstance] toString1 $currentGameState]]] [self] "setCurrentGameState"
        my jset currentGameState $currentGameState
    }
}
jregisterclass {org.allbinary.game.midlet.GameMidletStateFactory} ::GameMidletStateFactory

namespace eval ::GameMidletStateFactory {
    variable INSTANCEValue {}
    variable INSTANCESet 0
    proc staticGet_INSTANCE {} {
        variable INSTANCEValue
        variable INSTANCESet
        if {!$INSTANCESet} {
            set INSTANCESet 1
            set INSTANCEValue [::GameMidletStateFactory new]
        }
        return $INSTANCEValue
    }
    proc staticSet_INSTANCE {value} {
        variable INSTANCEValue
        variable INSTANCESet
        set INSTANCESet 1
        set INSTANCEValue $value
    }
    proc getInstance {} {
        return [::GameMidletStateFactory::staticGet_INSTANCE]
    }
}


