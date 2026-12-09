# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

if {[info object isa class ::AdvancedRTSLayerUtil]} {
    oo::define ::AdvancedRTSLayerUtil superclass ::JObject
} else {
oo::class create ::AdvancedRTSLayerUtil {
    superclass ::JObject
}
}

oo::define ::AdvancedRTSLayerUtil {
    method initDefaults_AdvancedRTSLayerUtil {} {
    }
    method initFields_AdvancedRTSLayerUtil {} {
        return
    }

    constructor {} {
        my initDefaults_AdvancedRTSLayerUtil
        next
        my initFields_AdvancedRTSLayerUtil
    }
    
    

    method createFakeRTSLayerHashtable {baseRaceTrackGeographicMap} {
        set hashtable [[::RTSLayerUtil::getInstance] createFakeRTSLayerHashtable $baseRaceTrackGeographicMap]
        $hashtable put [::WorkWaypoint::staticGet_ID] [[::SmallIntegerSingletonFactory::getInstance] getAt 50]
        return $hashtable
    }
}
jregisterclass {org.allbinary.game.layer.AdvancedRTSLayerUtil} ::AdvancedRTSLayerUtil

namespace eval ::AdvancedRTSLayerUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AdvancedRTSLayerUtil new]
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
        return [::AdvancedRTSLayerUtil::staticGet_instance]
    }
}


