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

if {[info object isa class ::TransformInfoHttpFactory]} {
    oo::define ::TransformInfoHttpFactory superclass ::JObject
} else {
oo::class create ::TransformInfoHttpFactory {
    superclass ::JObject
}
}

oo::define ::TransformInfoHttpFactory {
    method initDefaults_TransformInfoHttpFactory {} {
    }
    method initFields_TransformInfoHttpFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory} ::TransformInfoHttpFactory

namespace eval ::TransformInfoHttpFactory {
    proc getInstance {propertiesHashMap pageContext} {
        set logUtil [::LogUtil::getInstance]
        try {
            set weblisketSession [::WeblisketSession new $propertiesHashMap $pageContext]
            if {[expr {![[::StringValidationUtil::getInstance] isEmpty [$weblisketSession getStoreName]]}]} {
                set storeFrontInterface [::StoreFrontFactory::getInstance [$weblisketSession getStoreName]]
                if {[expr {$storeFrontInterface ne {}}]} {
                    return [::TransformInfoHttpStore new $storeFrontInterface $propertiesHashMap $pageContext]
                } else {
                    ::error [jexception Exception [string cat "No StoreFront with: " [$weblisketSession getStoreName]]]
                }
            } else {
                return [::TransformInfoHttpContext new $propertiesHashMap $pageContext]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] "TransformInfoFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            ::error $e
        }
    }
}


