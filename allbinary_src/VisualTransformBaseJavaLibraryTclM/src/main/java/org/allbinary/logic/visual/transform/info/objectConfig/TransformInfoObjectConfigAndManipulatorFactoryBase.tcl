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
# package org.allbinary.logic.visual.transform.info.objectConfig

if {[info object isa class ::TransformInfoObjectConfigAndManipulatorFactoryBase]} {
    oo::define ::TransformInfoObjectConfigAndManipulatorFactoryBase superclass ::JObject
} else {
oo::class create ::TransformInfoObjectConfigAndManipulatorFactoryBase {
    superclass ::JObject
}
}

oo::define ::TransformInfoObjectConfigAndManipulatorFactoryBase {
    method initDefaults_TransformInfoObjectConfigAndManipulatorFactoryBase {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_TransformInfoObjectConfigAndManipulatorFactoryBase {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_TransformInfoObjectConfigAndManipulatorFactoryBase
        next
        my initFields_TransformInfoObjectConfigAndManipulatorFactoryBase
    }
    
    method getInstance {args} {
        if {[llength $args] == 3 && [joverload $args {AbeClientInformationInterface TransformInfoInterface AbPath}]} {
            lassign $args abeClientInformation transformInfoInterface objectConfigFileAbPath
        ::error [jexception RuntimeException {}]
            return
        }
        if {[llength $args] == 2} {
            lassign $args abeClientInformation transformInfoInterface
        ::error [jexception RuntimeException {}]
            return
        }
        if {[llength $args] == 3 && [joverload $args {AbeClientInformationInterface TransformInfoInterface Document}]} {
            lassign $args abeClientInformation transformInfoInterface document
        ::error [jexception RuntimeException {}]
            return
        }
        return [next {*}$args]
    }
    
    
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase} ::TransformInfoObjectConfigAndManipulatorFactoryBase {::TransformInfoObjectConfigAndManipulatorFactoryInterface}

namespace eval ::TransformInfoObjectConfigAndManipulatorFactoryBase {
}


