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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfoObjectConfigAndManipulatorFactoryBase}

if {[info object isa class ::TransformInfoObjectConfigAndManipulatorFactory]} {
    oo::define ::TransformInfoObjectConfigAndManipulatorFactory superclass ::TransformInfoObjectConfigAndManipulatorFactoryBase
} else {
oo::class create ::TransformInfoObjectConfigAndManipulatorFactory {
    superclass ::TransformInfoObjectConfigAndManipulatorFactoryBase
}
}

oo::define ::TransformInfoObjectConfigAndManipulatorFactory {
    method initDefaults_TransformInfoObjectConfigAndManipulatorFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TransformInfoObjectConfigAndManipulatorFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformInfoObjectConfigAndManipulatorFactory
        next
        my initFields_TransformInfoObjectConfigAndManipulatorFactory
    }
    
    method getInstance {args} {
        if {[llength $args] == 3 && [joverload $args {AbeClientInformationInterface TransformInfoInterface AbPath}]} {
            lassign $args abeClientInformation transformInfoInterface objectConfigFileAbPath
        try {
            set data [[::CryptFileReader new [[::TransformInfoObjectConfigData::getInstance] jget UNCRYPTED_EXTENSION] [[::TransformInfoObjectConfigData::getInstance] jget ENCRYPTED_EXTENSION]] get $objectConfigFileAbPath]
            return [my getInstance $abeClientInformation $transformInfoInterface [::DomDocumentHelper::create $data]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Could Not Load Object Config" [::TransformInfoObjectConfigAndManipulatorFactory::getInstance] [[my jget commonStrings] jget GET_INSTANCE] $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args abeClientInformation transformInfoInterface
        try {
            set stringValidationUtil [::StringValidationUtil::getInstance]
            if {[expr {[expr {$transformInfoInterface ne {}}] && [expr {![$stringValidationUtil isEmpty [$transformInfoInterface getStoreName]]}]}]} {
                return [::GenericStoreTransformInfoObjectConfig new $abeClientInformation $transformInfoInterface]
            } else {
                return [::TransformInfoObjectConfig new $transformInfoInterface]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed To Get Instance: "
            if {[expr {$transformInfoInterface ne {}}]} {
                set error [string cat $error [$transformInfoInterface getName]]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [::TransformInfoObjectConfigAndManipulatorFactory::getInstance] [[my jget commonStrings] jget GET_INSTANCE] $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 3 && [joverload $args {AbeClientInformationInterface TransformInfoInterface Document}]} {
            lassign $args abeClientInformation transformInfoInterface document
        try {
            set stringValidationUtil [::StringValidationUtil::getInstance]
            if {[expr {[expr {$transformInfoInterface ne {}}] && [expr {![$stringValidationUtil isEmpty [$transformInfoInterface getStoreName]]}]}]} {
                return [::GenericStoreTransformInfoObjectConfig new $abeClientInformation $transformInfoInterface $document]
            } else {
                return [::TransformInfoObjectConfig new $transformInfoInterface $document]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed To Get Instance: "
            if {[expr {$transformInfoInterface ne {}}]} {
                set error [string cat $error [$transformInfoInterface getName]]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [::TransformInfoObjectConfigAndManipulatorFactory::getInstance] "getInstance(document)" $e
            }
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
    
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory} ::TransformInfoObjectConfigAndManipulatorFactory

namespace eval ::TransformInfoObjectConfigAndManipulatorFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformInfoObjectConfigAndManipulatorFactory new]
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
        return [::TransformInfoObjectConfigAndManipulatorFactory::staticGet_instance]
    }
}


