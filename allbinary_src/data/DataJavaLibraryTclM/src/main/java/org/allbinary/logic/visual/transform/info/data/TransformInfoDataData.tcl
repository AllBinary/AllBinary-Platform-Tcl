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
# package org.allbinary.logic.visual.transform.info.data

if {[info object isa class ::TransformInfoDataData]} {
    oo::define ::TransformInfoDataData superclass ::JObject
} else {
oo::class create ::TransformInfoDataData {
    superclass ::JObject
}
}

oo::define ::TransformInfoDataData {
    method initDefaults_TransformInfoDataData {} {
        my variable UNCRYPTED_EXTENSION ENCRYPTED_EXTENSION
        set UNCRYPTED_EXTENSION {}
        set ENCRYPTED_EXTENSION {}
    }
    method initFields_TransformInfoDataData {} {
        my jset UNCRYPTED_EXTENSION [[::CommonDataFileStrings::getInstance] jget UNCRYPTED_EXTENSION]
        my jset ENCRYPTED_EXTENSION [[::CommonDataFileStrings::getInstance] jget ENCRYPTED_EXTENSION]
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformInfoDataData
        next
        my initFields_TransformInfoDataData
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.data.TransformInfoDataData} ::TransformInfoDataData

namespace eval ::TransformInfoDataData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformInfoDataData new]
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
        return [::TransformInfoDataData::staticGet_instance]
    }
}


