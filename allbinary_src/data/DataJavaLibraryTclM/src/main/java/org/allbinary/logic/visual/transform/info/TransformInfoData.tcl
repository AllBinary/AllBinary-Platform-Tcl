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

if {[info object isa class ::TransformInfoData]} {
    oo::define ::TransformInfoData superclass ::JObject
} else {
oo::class create ::TransformInfoData {
    superclass ::JObject
}
}

oo::define ::TransformInfoData {
    method initDefaults_TransformInfoData {} {
        my variable PARENT MAPPED NAME DESCRIPTION CATEGORY OBJECTFILENAME OBJECT OBJECTCONFIGFILENAME OBJECTCONFIG TEMPLATEFILENAME TEMPLATE DATAFILENAME DATA LABEL OWNER PARTIAL
        set PARENT {}
        set MAPPED {}
        set NAME {}
        set DESCRIPTION {}
        set CATEGORY {}
        set OBJECTFILENAME {}
        set OBJECT {}
        set OBJECTCONFIGFILENAME {}
        set OBJECTCONFIG {}
        set TEMPLATEFILENAME {}
        set TEMPLATE {}
        set DATAFILENAME {}
        set DATA {}
        set LABEL {}
        set OWNER {}
        set PARTIAL {}
    }
    method initFields_TransformInfoData {} {
        my jset PARENT "TRANSFORM_INFO_PARENT"
        my jset MAPPED "TRANSFORM_INFO_MAPPED"
        my jset NAME "TRANSFORM_INFO_NAME"
        my jset DESCRIPTION "TRANSFORM_INFO_DESCRIPTION"
        my jset CATEGORY "TRANSFORM_INFO_CATEGORY"
        my jset OBJECTFILENAME "TRANSFORM_INFO_OBJECTFILENAME"
        my jset OBJECT "TRANSFORM_INFO_OBJECT"
        my jset OBJECTCONFIGFILENAME "TRANSFORM_INFO_OBJECTCONFIGFILENAME"
        my jset OBJECTCONFIG "TRANSFORM_INFO_OBJECTCONFIG"
        my jset TEMPLATEFILENAME "TRANSFORM_INFO_TEMPLATEFILENAME"
        my jset TEMPLATE "TRANSFORM_INFO_TEMPLATE"
        my jset DATAFILENAME "TRANSFORM_INFO_DATAFILENAME"
        my jset DATA "TRANSFORM_INFO_DATA"
        my jset LABEL "TRANSFORM_INFO_LABEL"
        my jset OWNER [string cat "OWNER_" [my jget NAME]]
        my jset PARTIAL [string cat "PARTIAL_" [my jget NAME]]
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformInfoData
        next
        my initFields_TransformInfoData
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoData} ::TransformInfoData

namespace eval ::TransformInfoData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformInfoData new]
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
        return [::TransformInfoData::staticGet_instance]
    }
}


