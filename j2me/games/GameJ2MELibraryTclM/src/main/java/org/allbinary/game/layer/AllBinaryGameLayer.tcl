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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryLayer}

if {[info object isa class ::AllBinaryGameLayer]} {
    oo::define ::AllBinaryGameLayer superclass ::AllBinaryLayer
} else {
oo::class create ::AllBinaryGameLayer {
    superclass ::AllBinaryLayer
}
}

oo::define ::AllBinaryGameLayer {
    method initDefaults_AllBinaryGameLayer {} {
        my variable commonStrings basicSetColorUtil RED paintable gameKeyEventList
        set commonStrings {}
        set basicSetColorUtil {}
        set RED {}
        set paintable {}
        set gameKeyEventList {}
    }
    method initFields_AllBinaryGameLayer {} {
        my jset commonStrings [::CommonStrings::getInstance]
        my jset basicSetColorUtil [::BasicColorSetUtil::getInstance]
        my jset RED [[::BasicColorFactory::getInstance] jget RED]
        my jset paintable [::AllBinaryGameLayer::createPaintable]
        my jset gameKeyEventList [::BasicArrayListD new]
        return
    }
    
    
    constructor {name layerInfo viewPosition} {
        my initDefaults_AllBinaryGameLayer
        next $name $layerInfo $viewPosition
        my initFields_AllBinaryGameLayer
    }
    
    method set {args} {
        if {[llength $args] == 1} {
            lassign $args gl
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
            return
        }
        return [next {*}$args]
    }
    
    method move {args} {
        if {[llength $args] == 0} {
            return
        }
        return [next {*}$args]
    }
    

    method getGameKeyEventList {} {
        return [my jget gameKeyEventList]
    }
    

    method processInput {allBinaryLayerManager} {
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
    

    method processTick {allBinaryLayerManager} {
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onViewPositionChangeEvent {} {
        my onChangeEvent [my jget viewPositionEvent]
    }
    

    method onChangeEvent {layerManagerEvent} {
        if {[::GameLayerUtil::isOnScreen [self]]} {
            my setVisible true
        } else {
            my setVisible false
        }
    }
    

    method paintFirst {graphics} {
        [my jget paintable] paint $graphics
    }
    

    method paintDebug {graphics} {
        set viewPosition [my getViewPosition]
        set viewX [$viewPosition getX]
        set viewY [$viewPosition getY]
        [my jget basicSetColorUtil] setBasicColorP $graphics [my jget RED]
        $graphics drawRect $viewX $viewY [my getWidth] [my getHeight]
    }
    

    method setWidth {width} {
        my [jsupermethod [self class] setLayerWidth] $width
        my setHalfWidth [expr {$width >> 1}]
    }
    

    method setHeight {height} {
        my [jsupermethod [self class] setLayerHeight] $height
        my setHalfHeight [expr {$height >> 1}]
    }
}
jregisterclass {org.allbinary.game.layer.AllBinaryGameLayer} ::AllBinaryGameLayer {::ViewPositionEventListenerInterface ::OpenGLSurfaceChangedInterface}

namespace eval ::AllBinaryGameLayer {
    proc createPaintable {} {
        if {[::SWTUtil::staticGet_isSWT]} {
            return [::SWTBlackPaintable new]
        }
        return [::NullPaintable::getInstance]
    }
}


