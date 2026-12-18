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
# package org.allbinary.business.user.commerce.money.payment.gateway.processor

if {[info object isa class ::PaymentProcessorInterfaceFactory]} {
    oo::define ::PaymentProcessorInterfaceFactory superclass ::JObject
} else {
oo::class create ::PaymentProcessorInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::PaymentProcessorInterfaceFactory {
    method initDefaults_PaymentProcessorInterfaceFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PaymentProcessorInterfaceFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_PaymentProcessorInterfaceFactory
        next
        my initFields_PaymentProcessorInterfaceFactory
    }
    

    method getInstance {transformInfoInterface} {
        try {
            set paymentTransactionInterface [[::PaymentTransactionInterfaceRequestFactory::getInstance] getInstance $transformInfoInterface]
            set gatewayName [[$paymentTransactionInterface getOrderHistory] getPaymentMethod]
            if {[expr {![[::StringValidationUtil::getInstance] isEmpty $gatewayName]}]} {
                set paymentType [[::PaymentTypeUtil::getInstance] get $gatewayName]
                set paymentProcessorInterfaceFactoryInterface [$paymentType getPaymentProcessorInterfaceFactoryInterface]
                return [$paymentProcessorInterfaceFactoryInterface getInstance $transformInfoInterface $paymentTransactionInterface]
            }
            ::error [jexception Exception "Error Getting PaymentProcessorInterface"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENTERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactory} ::PaymentProcessorInterfaceFactory

namespace eval ::PaymentProcessorInterfaceFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PaymentProcessorInterfaceFactory new]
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
        return [::PaymentProcessorInterfaceFactory::staticGet_instance]
    }
}


