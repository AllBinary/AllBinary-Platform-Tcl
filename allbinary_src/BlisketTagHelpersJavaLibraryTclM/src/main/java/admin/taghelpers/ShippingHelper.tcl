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
# package admin.taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TagHelper}

if {[info object isa class ::ShippingHelper]} {
    oo::define ::ShippingHelper superclass ::TagHelper
} else {
oo::class create ::ShippingHelper {
    superclass ::TagHelper
}
}

oo::define ::ShippingHelper {
    method initDefaults_ShippingHelper {} {
        my variable logUtil weblisketSession storeFrontInterface propertiesHashMap pageContext request shippingType
        set logUtil {}
        set weblisketSession {}
        set storeFrontInterface {}
        set propertiesHashMap {}
        set pageContext {}
        set request {}
        set shippingType {}
    }
    method initFields_ShippingHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_ShippingHelper
        next
        my initFields_ShippingHelper
        my jset pageContext $pageContext
        my jset request [$pageContext getRequest]
        set storeName [$hashMap get [[::StoreFrontData::getInstance] jget NAME]]
        if {[expr {$storeName ne {}}]} {
            my jset storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
        }
        my jset weblisketSession [::WeblisketSession new $hashMap $pageContext]
        my getFormData
    }
    
    method getFormData {args} {
        if {[llength $args] == 0} {
        my jset shippingType [[my jget request] getParameter [::ShippingMethodData::staticGet_NAME]]
            return
        }
        return [next {*}$args]
    }
    

    method setShippingType {} {
        my variable logUtil
        try {
            set success "Successfully Set Shipping Type"
            set order [[my jget weblisketSession] getOrder]
            $order setShippingMethod [my jget shippingType]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "setShippingType()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to view Shipping Type"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "setShippingType()" $e
            }
            return $error
        }
    }
}
jregisterclass {admin.taghelpers.ShippingHelper} ::ShippingHelper

namespace eval ::ShippingHelper {
}


