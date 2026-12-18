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

if {[info object isa class ::OrderHelper]} {
    oo::define ::OrderHelper superclass ::TagHelper
} else {
oo::class create ::OrderHelper {
    superclass ::TagHelper
}
}

oo::define ::OrderHelper {
    method initDefaults_OrderHelper {} {
        my variable logUtil weblisketSession storeFrontInterface propertiesHashMap pageContext request
        set logUtil {}
        set weblisketSession {}
        set storeFrontInterface {}
        set propertiesHashMap {}
        set pageContext {}
        set request {}
    }
    method initFields_OrderHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        return
    }
    
    constructor {propertiesHashMap pageContext} {
        my initDefaults_OrderHelper
        next
        my initFields_OrderHelper
        my jset propertiesHashMap $propertiesHashMap
        my jset pageContext $pageContext
        my jset request [$pageContext getRequest]
        set storeName [$propertiesHashMap get [[::StoreFrontData::getInstance] jget NAME]]
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $storeName]}]} {
            my jset storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
        }
        my jset weblisketSession [::WeblisketSession new [my jget propertiesHashMap] [my jget pageContext]]
    }
    

    method setPaymentGateway {} {
        my variable logUtil weblisketSession
        try {
            set paymentGatewayBoolean false
            set orderInterface [$weblisketSession getOrder]
            set requestPaymentGateway [[my jget request] getParameter [jstr [::PaymentGatewayData::staticGet_NAME]]]
            if {[expr {![[::StringValidationUtil::getInstance] isEmpty $requestPaymentGateway]}]} {
                $weblisketSession setPaymentMethod $requestPaymentGateway
                $orderInterface setPaymentMethod $requestPaymentGateway
                set paymentGatewayBoolean true
            }
            set paymentGatewayEntityInterface [::PaymentGatewayEntityFactory::getInstance]
            set paymentTypeVector [$paymentGatewayEntityInterface findPaymentTypeVectorByStore [$weblisketSession getStoreName]]
            if {[expr {[$paymentTypeVector size] == 1}]} {
                set paymentType [$paymentTypeVector get 0]
                set paymentGatewayInterface [$paymentGatewayEntityInterface getPaymentGatewayInterface [$weblisketSession getStoreName] $paymentType]
                set paymentGateway [$paymentGatewayInterface getName]
                $weblisketSession setPaymentMethod $paymentGateway
                $orderInterface setPaymentMethod $paymentGateway
                set paymentGatewayBoolean true
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Successfully set PaymentGateway Order: "
                $stringBuffer append [$orderInterface getId]
                $stringBuffer append " to: "
                $stringBuffer append [$orderInterface getPaymentMethod]
                $logUtil putF [jstr $stringBuffer] [self] "setPaymentGateway()"
            }
            return $paymentGatewayBoolean
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Failed to set PaymentGateway for Order: "
                try {
                    set orderInterface [$weblisketSession getOrder]
                    if {[expr {$orderInterface ne {}}]} {
                        $stringBuffer append [$orderInterface getId]
                        $stringBuffer append " to: "
                        $stringBuffer append [$orderInterface getPaymentMethod]
                    }
                } on error {ex jcatchOptions} {
            set ex [jcaughtThrowable $ex $jcatchOptions]
                    $stringBuffer append " Exception Getting"
                }
                $logUtil put [jstr $stringBuffer] [self] "setPaymentGateway()" $e
            }
            return false
        }
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        my variable logUtil weblisketSession
        try {
            set order [$weblisketSession getOrder]
            $order setStoreName [[my jget storeFrontInterface] getName]
            set result [[::OrderProcessorUtil::getInstance] process [$weblisketSession getUserName] $order]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF [string cat "Successfully Processed Order: " $result] [self] "processOrder()"
            }
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Failed to Process Order: "
            try {
                $stringBuffer append [[$weblisketSession getOrder] getId]
            } on error {ex jcatchOptions} {
            set ex [jcaughtThrowable $ex $jcatchOptions]
                $stringBuffer append " Exception Getting Id"
            }
            set error [jstr $stringBuffer]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget PROCESS] $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {admin.taghelpers.OrderHelper} ::OrderHelper

namespace eval ::OrderHelper {
}


