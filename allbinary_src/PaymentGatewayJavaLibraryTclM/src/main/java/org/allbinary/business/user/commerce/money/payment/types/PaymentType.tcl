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
# package org.allbinary.business.user.commerce.money.payment.types

if {[info object isa class ::PaymentType]} {
    oo::define ::PaymentType superclass ::JObject
} else {
oo::class create ::PaymentType {
    superclass ::JObject
}
}

oo::define ::PaymentType {
    method initDefaults_PaymentType {} {
        my variable basicPaymentType paymentTransactionInterfaceFactoryInterface paymentProcessorInterfaceFactoryInterface
        set basicPaymentType {}
        set paymentTransactionInterfaceFactoryInterface {}
        set paymentProcessorInterfaceFactoryInterface {}
    }
    method initFields_PaymentType {} {
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_PaymentType
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs basicPaymentType
                lappend jctorCalls [list jctor_PaymentType_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs basicPaymentType paymentTransactionInterfaceFactoryInterface paymentProcessorInterfaceFactoryInterface
                lappend jctorCalls [list jctor_PaymentType_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching PaymentType constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_PaymentType_1 {basicPaymentType} {
        my jset basicPaymentType $basicPaymentType
        my jset paymentTransactionInterfaceFactoryInterface {}
        my jset paymentProcessorInterfaceFactoryInterface {}
        [::PaymentTypeUtil::getInstance] add [self]
    }
    
    method jctor_PaymentType_2 {basicPaymentType paymentTransactionInterfaceFactoryInterface paymentProcessorInterfaceFactoryInterface} {
        my jset basicPaymentType $basicPaymentType
        my jset paymentTransactionInterfaceFactoryInterface $paymentTransactionInterfaceFactoryInterface
        my jset paymentProcessorInterfaceFactoryInterface $paymentProcessorInterfaceFactoryInterface
        [::PaymentTypeUtil::getInstance] add [self]
    }
    

    method getPaymentTransactionInterfaceFactoryInterface {} {
        my variable paymentTransactionInterfaceFactoryInterface
        if {[expr {$paymentTransactionInterfaceFactoryInterface eq {}}]} {
            ::error [jexception Exception "PaymentTransactionInterfaceFactoryInterface is Null"]
        }
        return $paymentTransactionInterfaceFactoryInterface
    }
    

    method getPaymentProcessorInterfaceFactoryInterface {} {
        my variable paymentProcessorInterfaceFactoryInterface
        if {[expr {$paymentProcessorInterfaceFactoryInterface eq {}}]} {
            ::error [jexception Exception "PaymentProcessorInterfaceFactoryInterface is Null"]
        }
        return $paymentProcessorInterfaceFactoryInterface
    }
    

    method toVector {} {
        my variable paymentTransactionInterfaceFactoryInterface paymentProcessorInterfaceFactoryInterface
        set vector [::BasicArrayListD new]
        $vector addAllList [[my getBasicPaymentType] toVector]
        if {[expr {$paymentTransactionInterfaceFactoryInterface ne {}}]} {
            $vector add [jclassname $paymentTransactionInterfaceFactoryInterface]
        }
        if {[expr {$paymentProcessorInterfaceFactoryInterface ne {}}]} {
            $vector add [jclassname $paymentProcessorInterfaceFactoryInterface]
        }
        return $vector
    }
    

    method toHashMap {} {
        my variable paymentTransactionInterfaceFactoryInterface paymentProcessorInterfaceFactoryInterface
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap putAll [[my getBasicPaymentType] toHashMap]
        if {[expr {$paymentTransactionInterfaceFactoryInterface ne {}}]} {
            $hashMap put [jstr [::PaymentGatewayData::staticGet_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE]] [jclassname $paymentTransactionInterfaceFactoryInterface]
        }
        if {[expr {$paymentProcessorInterfaceFactoryInterface ne {}}]} {
            $hashMap put [jstr [::PaymentGatewayData::staticGet_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE]] [jclassname $paymentProcessorInterfaceFactoryInterface]
        }
        return $hashMap
    }
    

    method getBasicPaymentType {} {
        return [my jget basicPaymentType]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.types.PaymentType} ::PaymentType

namespace eval ::PaymentType {
}


