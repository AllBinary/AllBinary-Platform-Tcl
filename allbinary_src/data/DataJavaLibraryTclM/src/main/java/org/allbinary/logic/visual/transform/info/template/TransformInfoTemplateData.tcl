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
# package org.allbinary.logic.visual.transform.info.template

if {[info object isa class ::TransformInfoTemplateData]} {
    oo::define ::TransformInfoTemplateData superclass ::JObject
} else {
oo::class create ::TransformInfoTemplateData {
    superclass ::JObject
}
}

oo::define ::TransformInfoTemplateData {
    method initDefaults_TransformInfoTemplateData {} {
        my variable UNCRYPTED_EXTENSION ENCRYPTED_EXTENSION
        set UNCRYPTED_EXTENSION {}
        set ENCRYPTED_EXTENSION {}
    }
    method initFields_TransformInfoTemplateData {} {
        my jset UNCRYPTED_EXTENSION "xsl"
        my jset ENCRYPTED_EXTENSION "abv"
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformInfoTemplateData
        next
        my initFields_TransformInfoTemplateData
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData} ::TransformInfoTemplateData

namespace eval ::TransformInfoTemplateData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformInfoTemplateData new]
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
        return [::TransformInfoTemplateData::staticGet_instance]
    }
}


