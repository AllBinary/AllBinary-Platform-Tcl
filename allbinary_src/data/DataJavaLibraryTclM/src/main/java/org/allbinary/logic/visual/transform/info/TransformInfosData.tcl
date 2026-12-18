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
# package org.allbinary.logic.visual.transform.info

if {[info object isa class ::TransformInfosData]} {
    oo::define ::TransformInfosData superclass ::JObject
} else {
oo::class create ::TransformInfosData {
    superclass ::JObject
}
}

oo::define ::TransformInfosData {
    method initDefaults_TransformInfosData {} {
        my variable NAME GROUP ALL PREVIEW SMALL_PREVIEW
        set NAME {}
        set GROUP {}
        set ALL {}
        set PREVIEW {}
        set SMALL_PREVIEW {}
    }
    method initFields_TransformInfosData {} {
        my jset NAME "TRANSFORM_INFOS_NAME"
        my jset GROUP "TRANSFORM_INFOS_GROUP"
        my jset ALL "TRANSFORM_INFOS_ALL"
        my jset PREVIEW "TRANSFORM_INFOS_PREVIEW"
        my jset SMALL_PREVIEW "TRANSFORM_INFOS_SMALL_PREVIEW"
        return
    }
    
    constructor {} {
        my initDefaults_TransformInfosData
        next
        my initFields_TransformInfosData
    }
    
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfosData} ::TransformInfosData

namespace eval ::TransformInfosData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformInfosData new]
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
        return [::TransformInfosData::staticGet_instance]
    }
}


