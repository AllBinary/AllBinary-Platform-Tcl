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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PlayerGameInput}

if {[info object isa class ::ScrollMapPlayerGameInput]} {
    oo::define ::ScrollMapPlayerGameInput superclass ::PlayerGameInput
} else {
oo::class create ::ScrollMapPlayerGameInput {
    superclass ::PlayerGameInput
}
}

oo::define ::ScrollMapPlayerGameInput {
    method initDefaults_ScrollMapPlayerGameInput {} {
        my variable inputProcessorArray border inputList isSingleKeyProcessing geographicMapInterface maxBottom maxRight scrollMapEvent
        set inputProcessorArray {}
        set border 0
        set inputList {}
        set isSingleKeyProcessing false
        set geographicMapInterface {}
        set maxBottom 0
        set maxRight 0
        set scrollMapEvent {}
    }
    method initFields_ScrollMapPlayerGameInput {} {
        my jset inputProcessorArray [jarray [[::InputFactory::getInstance] jget MAX] {} {ClassOrInterfaceType}]
        my jset border 150
        
        my jset isSingleKeyProcessing [expr {[[::Features::getInstance] isFeature [[::InputFeatureFactory::getInstance] jget SINGLE_KEY_REPEAT_PRESS]] || [[::Features::getInstance] isFeature [[::InputFeatureFactory::getInstance] jget SINGLE_KEY_PRESS]]}]
        
        
        
        my jset scrollMapEvent [::ScrollMapEvent new [self]]
        return
    }
    
    constructor {geographicMapInterface list playerInputId} {
        my initDefaults_ScrollMapPlayerGameInput
        next $list [::BasicArrayListD new] $playerInputId
        my initFields_ScrollMapPlayerGameInput
        my initInputProcessors
        my jset geographicMapInterface $geographicMapInterface
        my jset inputList $list
        my init
    }
    
    method move {args} {
        if {[llength $args] == 2} {
            lassign $args dx dy
        my variable scrollMapEvent
        set terrainTiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        $terrainTiledLayer moveDXY [expr {-$dx}] [expr {-$dy}]
        $scrollMapEvent setDxDy [expr {-$dx}] [expr {-$dy}]
        [::ScrollMapEventHandler::getInstance] fireEvent $scrollMapEvent
            return
        }
        return [next {*}$args]
    }
    
    method init {args} {
        if {[llength $args] == 0} {
        my jset maxBottom [my getSpecialHeight]
        my jset maxRight [my getSpecialWidth]
            return
        }
        return [next {*}$args]
    }
    

    method scrollMiddleX {} {
        set terrainTiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        set displayInfo [::DisplayInfoSingleton::getInstance]
        my move [expr {-[$terrainTiledLayer getXP]}] 0
        if {[expr {[$terrainTiledLayer getWidth] < [$displayInfo getLastWidth]}]} {
            set diffX [expr {[jint [expr {[$displayInfo getLastWidth] - [$terrainTiledLayer getWidth]}]] >> 1}]
            my move [expr {-$diffX}] 0
        } else {
            set diffX [expr {[jint [expr {[$terrainTiledLayer getWidth] - [$displayInfo getLastWidth]}]] >> 1}]
            my move $diffX 0
        }
    }
    

    method scrollY {anchor} {
        set terrainTiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        set displayInfo [::DisplayInfoSingleton::getInstance]
        if {[expr {$anchor == [::Graphics::staticGet_TOP]}]} {
            [my jget logUtil] putF "Top" [self] "scrollY"
        } elseif {[expr {$anchor == [::Graphics::staticGet_BOTTOM]}]} {
            [my jget logUtil] putF "Bottom" [self] "scrollY"
            set diffY [jint [expr {[$terrainTiledLayer getHeight] - [$displayInfo getLastHeight]}]]
            my move 0 $diffY
        } elseif {[expr {$anchor == [::Graphics::staticGet_VCENTER]}]} {
            [my jget logUtil] putF "Center" [self] "scrollY"
            set diffY [jdiv [jint [expr {[$terrainTiledLayer getHeight] - [$displayInfo getLastHeight]}]] 2]
            my move 0 $diffY
        } else {
            ::error [jexception Exception "No Such Anchor Supported"]
        }
    }
    

    method up {} {
        set y [jint [expr {[[[my jget geographicMapInterface] getAllBinaryTiledLayer] getYP] - 10}]]
        if {[my keepOnMapMinY $y]} {
            my move 0 [expr {-10}]
        }
    }
    

    method down {} {
        set y [jint [expr {[expr {-[[[my jget geographicMapInterface] getAllBinaryTiledLayer] getYP]}] + 10}]]
        if {[my keepOnMapMaxY $y]} {
            my move 0 10
        }
    }
    

    method right {} {
        set x [jint [expr {[[[my jget geographicMapInterface] getAllBinaryTiledLayer] getYP] + 10}]]
        if {[my keepOnMapMinX $x]} {
            my move 10 0
        }
    }
    

    method left {} {
        set x [jint [expr {[expr {-[[[my jget geographicMapInterface] getAllBinaryTiledLayer] getYP]}] - 10}]]
        if {[my keepOnMapMaxX $x]} {
            my move [expr {-10}] 0
        }
    }
    

    method initInputProcessors {} {
        my variable inputProcessorArray
        $inputProcessorArray set [::Canvas::staticGet_UP] [::ScrollMapUpGameInputProcessor new [self]]
        $inputProcessorArray set [::Canvas::staticGet_DOWN] [::ScrollMapDownGameInputProcessor new [self]]
        $inputProcessorArray set [::Canvas::staticGet_KEY_NUM9] [::ScrollMapRightGameInputProcessor new [self]]
        $inputProcessorArray set [::Canvas::staticGet_KEY_NUM7] [::ScrollMapLeftGameInputProcessor new [self]]
        ::GameInputProcessorUtil::init $inputProcessorArray
    }
    

    method processInputKey {key} {
        [[my jget inputProcessorArray] get $key] processEvent [::AllBinaryGameLayerManager::getNullInstance] [::GameKeyEvent::staticGet_NONE]
    }
    

    method processInput {layerManager} {
        my variable inputList
        try {
            set size [$inputList size]
            set key 0
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set gameKeyEvent [$inputList get $index]
                set key [$gameKeyEvent getKey]
                my processInputKey $key
            }
            if {[my jget isSingleKeyProcessing]} {
                my clear
            } else {
                my update
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget gameInputStrings] jget PROCESS_INPUT] $e
        }
    }
    

    method getSpecialHeight {} {
        set terrainTiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        set displayInfo [::DisplayInfoSingleton::getInstance]
        if {[expr {[$terrainTiledLayer getHeight] > [$displayInfo getLastHeight]}]} {
            return [jint [expr {[$terrainTiledLayer getHeight] - [$displayInfo getLastHeight]}]]
        } else {
            return [jint [expr {[jint [expr {[$displayInfo getLastHeight] - [$terrainTiledLayer getHeight]}]] + [$terrainTiledLayer getCellHeight]}]]
        }
    }
    

    method getSpecialWidth {} {
        set terrainTiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        set displayInfo [::DisplayInfoSingleton::getInstance]
        if {[expr {[$terrainTiledLayer getWidth] > [$displayInfo getLastWidth]}]} {
            return [jint [expr {[$terrainTiledLayer getWidth] - [$displayInfo getLastWidth]}]]
        } else {
            return [jint [expr {[jint [expr {[$displayInfo getLastWidth] - [$terrainTiledLayer getWidth]}]] + [$terrainTiledLayer getCellWidth]}]]
        }
    }
    

    method keepOnMapMaxY {newY} {
        set y [[[my jget geographicMapInterface] getAllBinaryTiledLayer] getYP]
        if {[expr {$y > [jint [expr {[my jget maxBottom] + [my jget border]}]]}]} {
            return false
        } else {
            return true
        }
    }
    

    method keepOnMapMinY {newY} {
        set y [[[my jget geographicMapInterface] getAllBinaryTiledLayer] getYP]
        if {[expr {$y < [expr {-[my jget border]}]}]} {
            return false
        } else {
            return true
        }
    }
    

    method keepOnMapMaxX {newX} {
        set x [[[my jget geographicMapInterface] getAllBinaryTiledLayer] getXP]
        if {[expr {$x < [jint [expr {[expr {-[my jget maxRight]}] - [my jget border]}]]}]} {
            return false
        } else {
            return true
        }
    }
    

    method keepOnMapMinX {newX} {
        set x [[[my jget geographicMapInterface] getAllBinaryTiledLayer] getXP]
        if {[expr {$x > [my jget border]}]} {
            return false
        } else {
            return true
        }
    }
}
jregisterclass {org.allbinary.game.input.ScrollMapPlayerGameInput} ::ScrollMapPlayerGameInput

namespace eval ::ScrollMapPlayerGameInput {
}


