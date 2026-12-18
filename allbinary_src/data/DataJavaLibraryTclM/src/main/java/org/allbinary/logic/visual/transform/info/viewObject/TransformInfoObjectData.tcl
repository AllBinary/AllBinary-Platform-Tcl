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
# package org.allbinary.logic.visual.transform.info.viewObject

if {[info object isa class ::TransformInfoObjectData]} {
    oo::define ::TransformInfoObjectData superclass ::JObject
} else {
oo::class create ::TransformInfoObjectData {
    superclass ::JObject
}
}

oo::define ::TransformInfoObjectData {
    method initDefaults_TransformInfoObjectData {} {
        my variable UNCRYPTED_EXTENSION ENCRYPTED_EXTENSION
        set UNCRYPTED_EXTENSION {}
        set ENCRYPTED_EXTENSION {}
    }
    method initFields_TransformInfoObjectData {} {
        my jset UNCRYPTED_EXTENSION "class"
        my jset ENCRYPTED_EXTENSION "abw"
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformInfoObjectData
        next
        my initFields_TransformInfoObjectData
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.viewObject.TransformInfoObjectData} ::TransformInfoObjectData

namespace eval ::TransformInfoObjectData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformInfoObjectData new]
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
        return [::TransformInfoObjectData::staticGet_instance]
    }
}


