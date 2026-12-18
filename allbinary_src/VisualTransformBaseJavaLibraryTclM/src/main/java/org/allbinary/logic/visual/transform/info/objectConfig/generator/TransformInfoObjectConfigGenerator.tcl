# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

if {[info object isa class ::TransformInfoObjectConfigGenerator]} {
    oo::define ::TransformInfoObjectConfigGenerator superclass ::JObject
} else {
oo::class create ::TransformInfoObjectConfigGenerator {
    superclass ::JObject
}
}

oo::define ::TransformInfoObjectConfigGenerator {
    method initDefaults_TransformInfoObjectConfigGenerator {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_TransformInfoObjectConfigGenerator {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_TransformInfoObjectConfigGenerator
        next
        my initFields_TransformInfoObjectConfigGenerator
    }
    

    method process {input} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGenerator} ::TransformInfoObjectConfigGenerator {::TransformInfoObjectConfigGeneratorInterface}

namespace eval ::TransformInfoObjectConfigGenerator {
}


