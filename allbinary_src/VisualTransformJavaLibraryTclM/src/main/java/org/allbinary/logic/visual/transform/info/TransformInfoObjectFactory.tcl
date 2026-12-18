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

if {[info object isa class ::TransformInfoObjectFactory]} {
    oo::define ::TransformInfoObjectFactory superclass ::JObject
} else {
oo::class create ::TransformInfoObjectFactory {
    superclass ::JObject
}
}

oo::define ::TransformInfoObjectFactory {
    method initDefaults_TransformInfoObjectFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TransformInfoObjectFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformInfoObjectFactory
        next
        my initFields_TransformInfoObjectFactory
    }
    

    method getInstance {abeClientInformation transformInfoInterface} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil putF [string cat "Creating View: " [$transformInfoInterface getName]] [self] [$commonStrings jget GET_INSTANCE]
            }
            set params [jarray 1 {} {ClassOrInterfaceType}]
            set classes [jarray 1 {} {ClassOrInterfaceType}]
            $classes set 0 {::TransformInfoInterface}
            $params set 0 $transformInfoInterface
            set anyType [[::AbeFactory::getInstance] getInstance $abeClientInformation [$transformInfoInterface getObjectFile] $classes $params]
            if {[expr {$anyType eq {}}]} {
                if {[expr {$transformInfoInterface ne {}}]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "\nNo Such View Name: "
                    $stringBuffer append [$transformInfoInterface getName]
                    $stringBuffer append "\nNo Such View Object: "
                    $stringBuffer append [$transformInfoInterface getObjectFile]
                    ::error [jexception Exception [jstr $stringBuffer]]
                } else {
                    ::error [jexception Exception "No Such View Object since transformInfo is null"]
                }
            }
            return $anyType
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed To Get Instance: "
            if {[expr {$transformInfoInterface ne {}}]} {
                set error [string cat $error [$transformInfoInterface getName]]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put $error [self] [$commonStrings jget GET_INSTANCE] $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory} ::TransformInfoObjectFactory

namespace eval ::TransformInfoObjectFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformInfoObjectFactory new]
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
        return [::TransformInfoObjectFactory::staticGet_instance]
    }
}


