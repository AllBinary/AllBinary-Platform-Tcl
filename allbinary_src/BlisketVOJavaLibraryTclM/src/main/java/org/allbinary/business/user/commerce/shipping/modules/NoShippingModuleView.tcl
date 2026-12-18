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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::NoShippingModule}

if {[info object isa class ::NoShippingModuleView]} {
    oo::define ::NoShippingModuleView superclass ::NoShippingModule
} else {
oo::class create ::NoShippingModuleView {
    superclass ::NoShippingModule
}
}

oo::define ::NoShippingModuleView {
    method initDefaults_NoShippingModuleView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_NoShippingModuleView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_NoShippingModuleView
        next
        my initFields_NoShippingModuleView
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
    

    method toXmlDoc {} {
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
    

    method validationInfo {} {
        return {}
    }
    

    method view {} {
        return {}
    }
}
jregisterclass {org.allbinary.business.user.commerce.shipping.modules.NoShippingModuleView} ::NoShippingModuleView {::DomNodeInterface}

namespace eval ::NoShippingModuleView {
}


