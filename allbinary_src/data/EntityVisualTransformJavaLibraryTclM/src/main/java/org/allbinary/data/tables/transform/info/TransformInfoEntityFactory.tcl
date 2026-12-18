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
# package org.allbinary.data.tables.transform.info

if {[info object isa class ::TransformInfoEntityFactory]} {
    oo::define ::TransformInfoEntityFactory superclass ::JObject
} else {
oo::class create ::TransformInfoEntityFactory {
    superclass ::JObject
}
}

oo::define ::TransformInfoEntityFactory {
    method initDefaults_TransformInfoEntityFactory {} {
    }
    method initFields_TransformInfoEntityFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tables.transform.info.TransformInfoEntityFactory} ::TransformInfoEntityFactory

namespace eval ::TransformInfoEntityFactory {
    proc getInstance {transformInfoObjectConfigGeneratorFactoryInterface transformInfoObjectConfigAndManipulatorFactoryInterface transformInfoFactoryInterface} {
        set logUtil [::LogUtil::getInstance]
        try {
            return [::TransformInfoEntity new $transformInfoObjectConfigGeneratorFactoryInterface $transformInfoObjectConfigAndManipulatorFactoryInterface $transformInfoFactoryInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] "TransformInfoEntityFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


