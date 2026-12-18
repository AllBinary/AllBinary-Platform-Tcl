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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

if {[info object isa class ::PaymentTransactionInterfaceFactory]} {
    oo::define ::PaymentTransactionInterfaceFactory superclass ::JObject
} else {
oo::class create ::PaymentTransactionInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::PaymentTransactionInterfaceFactory {
    method initDefaults_PaymentTransactionInterfaceFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PaymentTransactionInterfaceFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_PaymentTransactionInterfaceFactory
        next
        my initFields_PaymentTransactionInterfaceFactory
    }
    

    method getInstance {orderReview} {
        try {
            set gatewayName [$orderReview getPaymentMethod]
            if {[expr {$gatewayName ne {}}]} {
                set paymentType [[::PaymentTypeUtil::getInstance] get $gatewayName]
                set paymentTransactionInterfaceFactoryInterface [$paymentType getPaymentTransactionInterfaceFactoryInterface]
                set paymentTransactionInterface [$paymentTransactionInterfaceFactoryInterface getInstance $orderReview]
                return $paymentTransactionInterface
            }
            ::error [jexception Exception [string cat [string cat "Failed to create PaymentTransactionInterface: " "GatewayName is: "] $gatewayName]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENTERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put "Failed to generate test data" [self] [$commonStrings jget GET_INSTANCE] $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactory} ::PaymentTransactionInterfaceFactory

namespace eval ::PaymentTransactionInterfaceFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PaymentTransactionInterfaceFactory new]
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
        return [::PaymentTransactionInterfaceFactory::staticGet_instance]
    }
}


