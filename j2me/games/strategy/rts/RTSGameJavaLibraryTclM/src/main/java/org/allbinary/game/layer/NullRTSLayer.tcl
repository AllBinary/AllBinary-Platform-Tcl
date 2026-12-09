# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::NullPathFindingLayer}

if {[info object isa class ::NullRTSLayer]} {
    oo::define ::NullRTSLayer superclass ::NullPathFindingLayer
} else {
oo::class create ::NullRTSLayer {
    superclass ::NullPathFindingLayer
}
}

oo::define ::NullRTSLayer {
    method initDefaults_NullRTSLayer {} {
    }
    method initFields_NullRTSLayer {} {
        return
    }

    constructor {} {
        my initDefaults_NullRTSLayer
        next
        my initFields_NullRTSLayer
    }
    

    method getName {} {
        ::error [jexception RuntimeException {}]
    }
    

    method processInput {layerManager} {
        ::error [jexception RuntimeException {}]
    }
    

    method initInputProcessors {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getGameNotificationHud {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCurrentScrollSelectionForm {} {
        ::error [jexception RuntimeException {}]
    }
    

    method setCurrentScrollSelectionForm {currentScrollSelectionForm} {
        ::error [jexception RuntimeException {}]
    }
    

    method getBuildingScrollSelectionForm {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getPlayerGameInput {} {
        ::error [jexception RuntimeException {}]
    }
    

    method onEvent {eventObject} {
        ::error [jexception RuntimeException {}]
    }
    

    method onDestroyed {destroyedEvent} {
        ::error [jexception RuntimeException {}]
    }
    
    method processTick {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryLayerManager
        ::error [jexception RuntimeException {}]
            return
        }
        return [next {*}$args]
    }
    

    method getCapital {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getRTSFormInput {} {
        return [::NullRTSFormInputFactory::getInstance]
    }
    
    method add {args} {
        if {[llength $args] == 1} {
            lassign $args sound
        ::error [jexception RuntimeException {}]
            return
        }
        return [next {*}$args]
    }
    

    method getPlayerOwnedRTSLayers {} {
        ::error [jexception RuntimeException {}]
    }
    

    method implmentsArtificialIntelligenceCompositeInterface {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.game.layer.NullRTSLayer} ::NullRTSLayer {::RTSPlayerLayerInterface}

namespace eval ::NullRTSLayer {
    variable NULL_RTS_LAYERValue {}
    variable NULL_RTS_LAYERSet 0
    proc staticGet_NULL_RTS_LAYER {} {
        variable NULL_RTS_LAYERValue
        variable NULL_RTS_LAYERSet
        if {!$NULL_RTS_LAYERSet} {
            set NULL_RTS_LAYERSet 1
            set NULL_RTS_LAYERValue [::NullRTSLayer new]
        }
        return $NULL_RTS_LAYERValue
    }
    proc staticSet_NULL_RTS_LAYER {value} {
        variable NULL_RTS_LAYERValue
        variable NULL_RTS_LAYERSet
        set NULL_RTS_LAYERSet 1
        set NULL_RTS_LAYERValue $value
    }
}


