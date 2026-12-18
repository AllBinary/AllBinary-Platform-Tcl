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

if {[info object isa class ::PaymentGatewayInterfaceFactory]} {
    oo::define ::PaymentGatewayInterfaceFactory superclass ::JObject
} else {
oo::class create ::PaymentGatewayInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::PaymentGatewayInterfaceFactory {
    method initDefaults_PaymentGatewayInterfaceFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PaymentGatewayInterfaceFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_PaymentGatewayInterfaceFactory
        next
        my initFields_PaymentGatewayInterfaceFactory
    }
    
    method getInstance {args} {
        if {[llength $args] == 1 && [joverload $args {HttpServletRequest}]} {
            lassign $args httpServletRequest
        my variable logUtil
        set commonStrings [::CommonStrings::getInstance]
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENT]]} {
                $logUtil putF "Getting" [self] [$commonStrings jget GET_INSTANCE]
            }
            return [my getInstance [[::RequestParams new $httpServletRequest] toHashMap]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENTERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] "getInstance(HttpServletRequest)" $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {BasicPaymentType}]} {
            lassign $args paymentType
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [jstr [::PaymentGatewayData::staticGet_NAME]] [$paymentType getName]
        return [my getInstance $hashMap]
            return
        }
        if {[llength $args] == 1 && [joverload $args {HashMap}]} {
            lassign $args hashMap
        my variable logUtil
        set commonStrings [::CommonStrings::getInstance]
        try {
            set gatewayName [$hashMap get [jstr [::PaymentGatewayData::staticGet_NAME]]]
            set paymentType [[::BasicPaymentTypeUtil::getInstance] get $gatewayName]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENT]]} {
                $logUtil putF [string cat [string cat [string cat "Getting PaymentGatewayInterface for PaymentType: " [$paymentType getName]] " with: "] [jstr $hashMap]] [self] [$commonStrings jget GET_INSTANCE]
            }
            set paymentGatewayInterfaceFactoryInterface [$paymentType getPaymentGatewayInterfaceFactoryInterface]
            return [$paymentGatewayInterfaceFactoryInterface getInstance $hashMap]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENTERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
    
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory} ::PaymentGatewayInterfaceFactory {::PaymentGatewayInterfaceFactoryInterface}

namespace eval ::PaymentGatewayInterfaceFactory {
}


