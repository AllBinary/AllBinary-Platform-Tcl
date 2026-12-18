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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PaymentGatewayViewAbstract}

if {[info object isa class ::GatewayView]} {
    oo::define ::GatewayView superclass ::PaymentGatewayViewAbstract
} else {
oo::class create ::GatewayView {
    superclass ::PaymentGatewayViewAbstract
}
}

oo::define ::GatewayView {
    method initDefaults_GatewayView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_GatewayView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_GatewayView
        next $transformInfoInterface
        my initFields_GatewayView
    }
    

    method getFormData {request} {
        my [jsupermethod [self class] getFormData] $request
        if {[[::StringValidationUtil::getInstance] isEmpty [[my getPaymentGatewayPrimaryKey] getName]]} {
            [my getPaymentGatewayPrimaryKey] setName [[my getWeblisketSession] getPaymentMethod]
        }
    }
    

    method view {} {
        try {
            set paymentGatewayInterface [[::PaymentGatewayEntityFactory::getInstance] getPaymentGatewayInterface [[my getPaymentGatewayPrimaryKey] getStoreName] [[::BasicPaymentTypeUtil::getInstance] get [[my getPaymentGatewayPrimaryKey] getName]]]
            return [[::PaymentGatewayComponent new [my getTransformInfoInterface] $paymentGatewayInterface] view]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "edit()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.admin.payment.gateway.GatewayView} ::GatewayView

namespace eval ::GatewayView {
}


