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
# package org.allbinary.logic.visual.transform.info.objectConfig

if {[info object isa class ::TransformInfoObjectConfigData]} {
    oo::define ::TransformInfoObjectConfigData superclass ::JObject
} else {
oo::class create ::TransformInfoObjectConfigData {
    superclass ::JObject
}
}

oo::define ::TransformInfoObjectConfigData {
    method initDefaults_TransformInfoObjectConfigData {} {
        my variable NAME VARKEY UNCRYPTED_EXTENSION ENCRYPTED_EXTENSION
        set NAME {}
        set VARKEY {}
        set UNCRYPTED_EXTENSION {}
        set ENCRYPTED_EXTENSION {}
    }
    method initFields_TransformInfoObjectConfigData {} {
        my jset NAME "OBJECTCONFIG_NAME"
        my jset VARKEY "\$"
        my jset UNCRYPTED_EXTENSION [[::CommonDataFileStrings::getInstance] jget UNCRYPTED_EXTENSION]
        my jset ENCRYPTED_EXTENSION [[::CommonDataFileStrings::getInstance] jget ENCRYPTED_EXTENSION]
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformInfoObjectConfigData
        next
        my initFields_TransformInfoObjectConfigData
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData} ::TransformInfoObjectConfigData

namespace eval ::TransformInfoObjectConfigData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformInfoObjectConfigData new]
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
        return [::TransformInfoObjectConfigData::staticGet_instance]
    }
}


