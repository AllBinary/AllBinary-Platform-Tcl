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
# package views.admin.payment.gateway
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfoHttpComposite}

if {[info object isa class ::PaymentGatewayViewAbstract]} {
    oo::define ::PaymentGatewayViewAbstract superclass ::TransformInfoHttpComposite
} else {
oo::class create ::PaymentGatewayViewAbstract {
    superclass ::TransformInfoHttpComposite
}
}

oo::define ::PaymentGatewayViewAbstract {
    method initDefaults_PaymentGatewayViewAbstract {} {
        my variable paymentGatewayPrimaryKey
        set paymentGatewayPrimaryKey {}
    }
    method initFields_PaymentGatewayViewAbstract {} {
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_PaymentGatewayViewAbstract
        next $transformInfoInterface
        my getFormData [[my getPageContext] getRequest]
    }
    

    method getFormData {request} {
        set storeName [[my getWeblisketSession] getStoreName]
        set gatewayName [$request getParameter [jstr [::PaymentGatewayData::staticGet_NAME]]]
        my setPaymentGatewayPrimaryKey [::PaymentGatewayPrimaryKey new $storeName $gatewayName]
    }
    

    method getPaymentGatewayPrimaryKey {} {
        return [my jget paymentGatewayPrimaryKey]
    }
    

    method setPaymentGatewayPrimaryKey {paymentGatewayPrimaryKey} {
        my jset paymentGatewayPrimaryKey $paymentGatewayPrimaryKey
    }
}
jregisterclass {views.admin.payment.gateway.PaymentGatewayViewAbstract} ::PaymentGatewayViewAbstract

namespace eval ::PaymentGatewayViewAbstract {
}


