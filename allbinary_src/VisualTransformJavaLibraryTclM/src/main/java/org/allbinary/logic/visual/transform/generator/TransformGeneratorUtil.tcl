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
# package org.allbinary.logic.visual.transform.generator

if {[info object isa class ::TransformGeneratorUtil]} {
    oo::define ::TransformGeneratorUtil superclass ::JObject
} else {
oo::class create ::TransformGeneratorUtil {
    superclass ::JObject
}
}

oo::define ::TransformGeneratorUtil {
    method initDefaults_TransformGeneratorUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TransformGeneratorUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformGeneratorUtil
        next
        my initFields_TransformGeneratorUtil
    }
    
    method generate {args} {
        if {[llength $args] == 3 && [joverload $args {AbeClientInformationInterface TransformInfoInterface TransformInfoInterface}]} {
            lassign $args abeClientInformation transformInfoInterface ownerTransformInfoInterface
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "Generating View: " [$transformInfoInterface getName]] [self] "generate()"
            }
            set componentInterface [[::TransformFactory::getInstance] getInstance $abeClientInformation [$transformInfoInterface getName] $ownerTransformInfoInterface]
            set result [$componentInterface view]
            set httpTransformInfoInterface [$componentInterface getTransformInfoInterface]
            set inputOutputTypeData [::InputOutputTypeData::getInstance]
            if {[expr {[jstringfind $result "<HTML>" first] >= 0}]} {
                [$httpTransformInfoInterface getPropertiesHashMap] put [$inputOutputTypeData jget NAME] [$inputOutputTypeData jget DEFAULT]
            } else {
                [$httpTransformInfoInterface getPropertiesHashMap] put [$inputOutputTypeData jget NAME] [$inputOutputTypeData jget DEFAULT_FRAGMENT]
            }
            [::StoreFileGenerator new [$componentInterface getTransformInfoInterface]] process $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put "Failed to generate a view" [self] "generate()" $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 3 && [joverload $args {AbeClientInformationInterface TransformInfoDomNode TransformInfoInterface}]} {
            lassign $args abeClientInformation transformInfoDomNode ownerTransformInfoInterface
        my generate $abeClientInformation [$transformInfoDomNode getTransformInfoInterface] $ownerTransformInfoInterface
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil} ::TransformGeneratorUtil

namespace eval ::TransformGeneratorUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformGeneratorUtil new]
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
        return [::TransformGeneratorUtil::staticGet_instance]
    }
}


