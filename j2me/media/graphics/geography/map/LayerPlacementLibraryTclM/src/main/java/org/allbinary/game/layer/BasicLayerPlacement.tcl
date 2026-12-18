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

if {[info object isa class ::BasicLayerPlacement]} {
    oo::define ::BasicLayerPlacement superclass ::JObject
} else {
oo::class create ::BasicLayerPlacement {
    superclass ::JObject
}
}

oo::define ::BasicLayerPlacement {
    method initDefaults_BasicLayerPlacement {} {
        my variable layerType width height
        set layerType {}
        set width 0
        set height 0
    }
    method initFields_BasicLayerPlacement {} {
        
        
        
        return
    }
    
    constructor {layerType width height} {
        my initDefaults_BasicLayerPlacement
        next
        my jset layerType $layerType
        my jset width $width
        my jset height $height
    }
    

    method getWidth {} {
        return [my jget width]
    }
    

    method getHeight {} {
        return [my jget height]
    }
    

    method getLayerType {} {
        return [my jget layerType]
    }
    

    method setLayerType {layerType} {
        my jset layerType $layerType
    }
}
jregisterclass {org.allbinary.game.layer.BasicLayerPlacement} ::BasicLayerPlacement

namespace eval ::BasicLayerPlacement {
}


