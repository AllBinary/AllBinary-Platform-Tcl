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

if {[info object isa class ::TransformInfoObjectConfigNoManipulationFactory]} {
    oo::define ::TransformInfoObjectConfigNoManipulationFactory superclass ::JObject
} else {
oo::class create ::TransformInfoObjectConfigNoManipulationFactory {
    superclass ::JObject
}
}

oo::define ::TransformInfoObjectConfigNoManipulationFactory {
    method initDefaults_TransformInfoObjectConfigNoManipulationFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TransformInfoObjectConfigNoManipulationFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformInfoObjectConfigNoManipulationFactory
        next
        my initFields_TransformInfoObjectConfigNoManipulationFactory
    }
    

    method getInstance {transformInfoInterface objectConfigFileAbPath} {
        try {
            set transformInfoObjectConfigData [::TransformInfoObjectConfigData::getInstance]
            set data [[::CryptFileReader new [$transformInfoObjectConfigData jget UNCRYPTED_EXTENSION] [[$transformInfoObjectConfigData getInstance] jget ENCRYPTED_EXTENSION]] get $objectConfigFileAbPath]
            return [::TransformInfoObjectConfig new $transformInfoInterface [::DomDocumentHelper::create $data]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Could Not Load Object Config" [self] [$commonStrings jget GET_INSTANCE] $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigNoManipulationFactory} ::TransformInfoObjectConfigNoManipulationFactory

namespace eval ::TransformInfoObjectConfigNoManipulationFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformInfoObjectConfigNoManipulationFactory new]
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
        return [::TransformInfoObjectConfigNoManipulationFactory::staticGet_instance]
    }
}


