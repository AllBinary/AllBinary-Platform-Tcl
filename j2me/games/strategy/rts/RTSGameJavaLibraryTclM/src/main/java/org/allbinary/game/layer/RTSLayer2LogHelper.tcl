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
# package org.allbinary.game.layer

if {[info object isa class ::RTSLayer2LogHelper]} {
    oo::define ::RTSLayer2LogHelper superclass ::JObject
} else {
oo::class create ::RTSLayer2LogHelper {
    superclass ::JObject
}
}

oo::define ::RTSLayer2LogHelper {
    method initDefaults_RTSLayer2LogHelper {} {
    }
    method initFields_RTSLayer2LogHelper {} {
        return
    }

    constructor {} {
        my initDefaults_RTSLayer2LogHelper
        next
        my initFields_RTSLayer2LogHelper
    }
    
    

    method steeringUp {pathFindingLayerInterface} {
    }
    

    method steeringFireOrStop {pathFindingLayerInterface} {
    }
    

    method buildingAbove {pathFindingLayerInterface} {
    }
    

    method buildingChaseLeft {pathFindingLayerInterface angle} {
    }
    

    method buildingChaseRight {pathFindingLayerInterface angle} {
    }
    

    method buildingDown {pathFindingLayerInterface} {
    }
    

    method buildingChaseDown {pathFindingLayerInterface angle} {
    }
    

    method buildingChaseUp {pathFindingLayerInterface angle} {
    }
    

    method buildingLeft {} {
    }
    

    method buildingRight {} {
    }
}
jregisterclass {org.allbinary.game.layer.RTSLayer2LogHelper} ::RTSLayer2LogHelper

namespace eval ::RTSLayer2LogHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::RTSLayer2LogHelper new]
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
        return [::RTSLayer2LogHelper::staticGet_instance]
    }
}


