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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryGameLayer}

if {[info object isa class ::PlayerGameInputGameLayer]} {
    oo::define ::PlayerGameInputGameLayer superclass ::AllBinaryGameLayer
} else {
oo::class create ::PlayerGameInputGameLayer {
    superclass ::AllBinaryGameLayer
}
}

oo::define ::PlayerGameInputGameLayer {
    method initDefaults_PlayerGameInputGameLayer {} {
        my jset playerGameInput {}
    }
    method initFields_PlayerGameInputGameLayer {} {
        
        return
    }
    
    constructor {playerInputId} {
        my initDefaults_PlayerGameInputGameLayer
        next [[::StringUtil::getInstance] jget EMPTY_STRING] [::Rectangle new [[::PointFactory::getInstance] jget ZERO_ZERO] 0 0] [::StaticViewPosition new 0 0 0]
        my initFields_PlayerGameInputGameLayer
        my jset playerGameInput [::PlayerGameInput new [my getGameKeyEventList] [::BasicArrayListD new] $playerInputId]
        set canvasStrings [::CanvasStrings::getInstance]
        [my jget logUtil] putF "Danger Danger Danger: Should Not Be Called Except For Testing Input" [self] [$canvasStrings jget PAINT]
    }
    

    method getPlayerGameInput {} {
        return [my jget playerGameInput]
    }
    

    method initInputProcessors {} {
    }
    

    method processInput {myManager} {
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.layer.PlayerGameInputGameLayer} ::PlayerGameInputGameLayer {::PlayerGameInputCompositeInterface}

namespace eval ::PlayerGameInputGameLayer {
}


