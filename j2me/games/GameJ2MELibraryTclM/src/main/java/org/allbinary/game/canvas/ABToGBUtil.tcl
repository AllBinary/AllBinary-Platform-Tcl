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
# package org.allbinary.game.canvas

if {[info object isa class ::ABToGBUtil]} {
    oo::define ::ABToGBUtil superclass ::JObject
} else {
oo::class create ::ABToGBUtil {
    superclass ::JObject
}
}

oo::define ::ABToGBUtil {
    method initDefaults_ABToGBUtil {} {
        my variable abCanvas allBinaryGameLayerManager
        set abCanvas {}
        set allBinaryGameLayerManager {}
    }
    method initFields_ABToGBUtil {} {
        my jset abCanvas [::NullCanvas::staticGet_NULL_CANVAS]
        my jset allBinaryGameLayerManager [::AllBinaryGameLayerManager::getNullInstance]
        return
    }

    constructor {} {
        my initDefaults_ABToGBUtil
        next
        my initFields_ABToGBUtil
    }
    
}
jregisterclass {org.allbinary.game.canvas.ABToGBUtil} ::ABToGBUtil

namespace eval ::ABToGBUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ABToGBUtil new]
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
        return [::ABToGBUtil::staticGet_instance]
    }
}


