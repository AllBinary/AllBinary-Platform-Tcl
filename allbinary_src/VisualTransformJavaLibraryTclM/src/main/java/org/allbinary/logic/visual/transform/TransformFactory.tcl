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
# package org.allbinary.logic.visual.transform

if {[info object isa class ::TransformFactory]} {
    oo::define ::TransformFactory superclass ::JObject
} else {
oo::class create ::TransformFactory {
    superclass ::JObject
}
}

oo::define ::TransformFactory {
    method initDefaults_TransformFactory {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_TransformFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformFactory
        next
        my initFields_TransformFactory
    }
    
    method getInstance {args} {
        if {[llength $args] == 3 && [joverload $args {AbeClientInformationInterface String TransformInfoInterface}]} {
            lassign $args abeClientInformation viewName ownerTransformInfoInterface
        my variable logUtil commonStrings
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                $logUtil putF [string cat "Creating Transform: " $viewName] [self] [$commonStrings jget GET_INSTANCE]
            }
            set ownerTransformInfoHttpInterface $ownerTransformInfoInterface
            set transformInfoEntity [::TransformInfoEntityBuilder::getInstance]
            set transformInfoInterface [$transformInfoEntity get $viewName [$ownerTransformInfoHttpInterface getPropertiesHashMap] [$ownerTransformInfoHttpInterface getPageContext]]
            if {[expr {$transformInfoInterface eq {}}]} {
                ::error [jexception Exception [string cat "No Such View In DB: " $viewName]]
            }
            $transformInfoInterface setChild
            set anyType [[::TransformInfoObjectFactory::getInstance] getInstance $abeClientInformation $transformInfoInterface]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                $logUtil putF [string cat "Created Transform: " $viewName] [self] [$commonStrings jget GET_INSTANCE]
            }
            return $anyType
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 3 && [joverload $args {AbeClientInformationInterface HashMap PageContext}]} {
            lassign $args abeClientInformation propertiesHashMap pageContext
        my variable logUtil commonStrings
        try {
            set transformInfoData [::TransformInfoData::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                $logUtil putF [string cat "Creating Transform: " [jstr [$propertiesHashMap get [$transformInfoData jget NAME]]]] [self] [$commonStrings jget GET_INSTANCE]
            }
            set transformInfoEntity [::TransformInfoEntityBuilder::getInstance]
            set transformInfoInterface [$transformInfoEntity get [$propertiesHashMap get [$transformInfoData jget NAME]] $propertiesHashMap $pageContext]
            if {[expr {$transformInfoInterface ne {}}]} {
                $transformInfoInterface override $propertiesHashMap
            } else {
                set transformInfoInterface [::TransformInfoHttpFactory::getInstance $propertiesHashMap $pageContext]
            }
            set anyType [[::TransformInfoObjectFactory::getInstance] getInstance $abeClientInformation $transformInfoInterface]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                $logUtil putF [string cat "Created Transform: " [jstr [$propertiesHashMap get [$transformInfoData jget NAME]]]] [self] [$commonStrings jget GET_INSTANCE]
            }
            return $anyType
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Failed To Get Instance: "
                $stringBuffer append [$propertiesHashMap get [[::TransformInfoData::getInstance] jget NAME]]
                $stringBuffer append "->TransformFactory"
                $logUtil put [jstr $stringBuffer] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args abeClientInformation transformInfoInterface
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                $logUtil putF [string cat "Creating Transform: " [$transformInfoInterface getName]] [self] "getInstance(TransformInfoInterface)"
            }
            set anyType [[::TransformInfoObjectFactory::getInstance] getInstance $abeClientInformation $transformInfoInterface]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                $logUtil putF [string cat "Created Transform: " [$transformInfoInterface getName]] [self] "getInstance(TransformInfoInterface)"
            }
            return $anyType
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "getInstance(TransformInfoInterface)" $e
            }
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
    
}
jregisterclass {org.allbinary.logic.visual.transform.TransformFactory} ::TransformFactory

namespace eval ::TransformFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformFactory new]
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
        return [::TransformFactory::staticGet_instance]
    }
}


