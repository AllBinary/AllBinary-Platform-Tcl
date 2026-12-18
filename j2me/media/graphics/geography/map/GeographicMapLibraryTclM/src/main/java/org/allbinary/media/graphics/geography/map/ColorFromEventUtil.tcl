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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::ColorFromEventUtil]} {
    oo::define ::ColorFromEventUtil superclass ::JObject
} else {
oo::class create ::ColorFromEventUtil {
    superclass ::JObject
}
}

oo::define ::ColorFromEventUtil {
    method initDefaults_ColorFromEventUtil {} {
        my variable YELLOW COLOR_INT
        set YELLOW {}
        set COLOR_INT 0
    }
    method initFields_ColorFromEventUtil {} {
        my jset YELLOW [[::BasicColorFactory::getInstance] jget YELLOW]
        my jset COLOR_INT [junbox [my jget YELLOW] intValue]
        return
    }

    constructor {} {
        my initDefaults_ColorFromEventUtil
        next
        my initFields_ColorFromEventUtil
    }
    
    

    method getForegroundColor {gameCanvasInterface} {
        set color [my jget YELLOW]
        set geographicMapCompositeInterface [$gameCanvasInterface getLayerManager]
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        if {[expr {$geographicMapInterface ne {}}]} {
            set foregroundBasicColor [$geographicMapInterface getForegroundBasicColor]
            set color $foregroundBasicColor
        }
        return $color
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.ColorFromEventUtil} ::ColorFromEventUtil

namespace eval ::ColorFromEventUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ColorFromEventUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::ColorFromEventUtil::staticGet_instance]
    }
}


