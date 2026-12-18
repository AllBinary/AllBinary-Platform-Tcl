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
# package org.allbinary.business.user.commerce.shipping.modules
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicWeightShippingModule}

if {[info object isa class ::BasicWeightShippingModuleView]} {
    oo::define ::BasicWeightShippingModuleView superclass ::BasicWeightShippingModule
} else {
oo::class create ::BasicWeightShippingModuleView {
    superclass ::BasicWeightShippingModule
}
}

oo::define ::BasicWeightShippingModuleView {
    method initDefaults_BasicWeightShippingModuleView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_BasicWeightShippingModuleView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_BasicWeightShippingModuleView
        next
        my initFields_BasicWeightShippingModuleView
    }
    

    method isValid {} {
        return {}
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method validationInfo {} {
        return {}
    }
    

    method toXmlNode {document} {
        try {
            set shippingMethodNode [$document createElement [::ShippingMethodData::staticGet_NAME]]
            $shippingMethodNode appendChild [::ModDomHelper::createNameValueNodes $document [::ShippingMethodData::staticGet_NAME] [my getName]]
            $shippingMethodNode appendChild [::ModDomHelper::createNameValueNodes $document [::ShippingMethodData::staticGet_DESCRIPTION] [my getDescription]]
            return $shippingMethodNode
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "toXmlNode" $e
            }
            return {}
        }
    }
    

    method toXmlDoc {} {
        try {
            set document [::DomDocumentHelper::create]
            return $document
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "toXmlDoc" $e
            }
            return {}
        }
    }
    

    method view {} {
        try {
            return [[my jget commonStrings] jget NOT_IMPLEMENTED]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view" $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView} ::BasicWeightShippingModuleView {::DomNodeInterface}

namespace eval ::BasicWeightShippingModuleView {
}


