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
# package org.allbinary.business.user.commerce.money.payment.gateway

if {[info object isa class ::PaymentGatewayView]} {
    oo::define ::PaymentGatewayView superclass ::JObject
} else {
oo::class create ::PaymentGatewayView {
    superclass ::JObject
}
}

oo::define ::PaymentGatewayView {
    method initDefaults_PaymentGatewayView {} {
        my variable logUtil commonStrings paymentGatewayInterface
        set logUtil {}
        set commonStrings {}
        set paymentGatewayInterface {}
    }
    method initFields_PaymentGatewayView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {paymentGatewayInterface} {
        my initDefaults_PaymentGatewayView
        next
        my initFields_PaymentGatewayView
        my jset paymentGatewayInterface $paymentGatewayInterface
    }
    

    method getPaymentGatewayInterface {} {
        return [my jget paymentGatewayInterface]
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        return $hashMap
    }
    

    method toXmlNode {document} {
        my variable logUtil commonStrings
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [$commonStrings jget START] [self] "toXmlNode"
            }
            set hashMap [[::PaymentGatewayMapping new [my jget paymentGatewayInterface]] toHashMap]
            $hashMap putAll [my toHashMap]
            set paymentGatewayNode [::ModDomHelper::createNodeWithValueNodes $document [jstr [::PaymentGatewayData::staticGet_NAME]] $hashMap]
            return $paymentGatewayNode
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XSLLOGGINGERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] "toXmlNode" $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayView} ::PaymentGatewayView {::DomNodeInterface}

namespace eval ::PaymentGatewayView {
}


