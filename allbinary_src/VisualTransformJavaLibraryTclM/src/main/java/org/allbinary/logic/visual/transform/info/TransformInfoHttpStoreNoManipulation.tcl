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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfoHttpStore}

if {[info object isa class ::TransformInfoHttpStoreNoManipulation]} {
    oo::define ::TransformInfoHttpStoreNoManipulation superclass ::TransformInfoHttpStore
} else {
oo::class create ::TransformInfoHttpStoreNoManipulation {
    superclass ::TransformInfoHttpStore
}
}

oo::define ::TransformInfoHttpStoreNoManipulation {
    method initDefaults_TransformInfoHttpStoreNoManipulation {} {
    }
    method initFields_TransformInfoHttpStoreNoManipulation {} {
        return
    }
    
    constructor {propertiesHashMap pageContext} {
        next $propertiesHashMap $pageContext
    }
    

    method setObjectConfigFile {value} {
        my setObjectConfigFileName $value
        my setObjectConfigInterface [[::TransformInfoObjectConfigNoManipulationFactory::getInstance] getInstance [self] [my getObjectConfigFilePath]]
    }
    

    method setObjectConfig {value} {
        ::error [jexception Exception "Should not set from config"]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreNoManipulation} ::TransformInfoHttpStoreNoManipulation

namespace eval ::TransformInfoHttpStoreNoManipulation {
}


