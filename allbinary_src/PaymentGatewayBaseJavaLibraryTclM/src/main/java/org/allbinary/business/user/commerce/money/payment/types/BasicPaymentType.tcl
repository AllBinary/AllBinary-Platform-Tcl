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

if {[info object isa class ::BasicPaymentType]} {
    oo::define ::BasicPaymentType superclass ::JObject
} else {
oo::class create ::BasicPaymentType {
    superclass ::JObject
}
}

oo::define ::BasicPaymentType {
    method initDefaults_BasicPaymentType {} {
        my variable name value paymentGatewayInterfaceFactoryInterface paymentGatewayDomNodeFactoryInterface
        set name {}
        set value {}
        set paymentGatewayInterfaceFactoryInterface {}
        set paymentGatewayDomNodeFactoryInterface {}
    }
    method initFields_BasicPaymentType {} {
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_BasicPaymentType
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs paymentMethod
                lappend jctorCalls [list jctor_BasicPaymentType_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs paymentMethod paymentGatewayInterfaceFactoryInterface paymentGatewayDomNodeFactoryInterface
                lappend jctorCalls [list jctor_BasicPaymentType_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching BasicPaymentType constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicPaymentType_1 {paymentMethod} {
        my init $paymentMethod
    }
    
    method jctor_BasicPaymentType_2 {paymentMethod paymentGatewayInterfaceFactoryInterface paymentGatewayDomNodeFactoryInterface} {
        my init $paymentMethod
        my jset paymentGatewayInterfaceFactoryInterface $paymentGatewayInterfaceFactoryInterface
        my jset paymentGatewayDomNodeFactoryInterface $paymentGatewayDomNodeFactoryInterface
    }
    

    method init {paymentMethod} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set UNDERSCORE "_"
        $hashMap put [[::CommonSeps::getInstance] jget SPACE] $UNDERSCORE
        $hashMap put [[::AbPathData::getInstance] jget EXTENSION_SEP] $UNDERSCORE
        $hashMap put "-" $UNDERSCORE
        set replace [::Replace new $hashMap]
        my jset name [$replace all $paymentMethod]
        my jset value $paymentMethod
        [::BasicPaymentTypeUtil::getInstance] add [self]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getValue {} {
        return [my jget value]
    }
    

    method getPaymentGatewayInterfaceFactoryInterface {} {
        my variable paymentGatewayInterfaceFactoryInterface
        if {[expr {$paymentGatewayInterfaceFactoryInterface eq {}}]} {
            ::error [jexception Exception "PaymentGatewayInterfaceFactoryInterface is Null"]
        }
        return $paymentGatewayInterfaceFactoryInterface
    }
    

    method getPaymentGatewayDomNodeFactoryInterface {} {
        my variable paymentGatewayDomNodeFactoryInterface
        if {[expr {$paymentGatewayDomNodeFactoryInterface eq {}}]} {
            ::error [jexception Exception "PaymentGatewayDomNodeFactoryInterface is Null"]
        }
        return $paymentGatewayDomNodeFactoryInterface
    }
    

    method getKey {} {
        return [my getName]
    }
    

    method toVector {} {
        set vector [::BasicArrayListD new]
        $vector add [my jget name]
        $vector add [my jget value]
        return $vector
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [jstr [::PaymentGatewayData::staticGet_NAME]] [my jget name]
        $hashMap put [jstr [::PaymentGatewayData::staticGet_VALUE]] [my jget value]
        return $hashMap
    }
    

    method toString {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType} ::BasicPaymentType

namespace eval ::BasicPaymentType {
}


