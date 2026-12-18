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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::PaymentGatewayComponent]} {
    oo::define ::PaymentGatewayComponent superclass ::HttpStoreComponentView
} else {
oo::class create ::PaymentGatewayComponent {
    superclass ::HttpStoreComponentView
}
}

oo::define ::PaymentGatewayComponent {
    method initDefaults_PaymentGatewayComponent {} {
        my variable logUtil paymentGatewayInterface
        set logUtil {}
        set paymentGatewayInterface {}
    }
    method initFields_PaymentGatewayComponent {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface paymentGatewayInterface} {
        my initDefaults_PaymentGatewayComponent
        next $transformInfoInterface
        my initFields_PaymentGatewayComponent
        my jset paymentGatewayInterface $paymentGatewayInterface
    }
    

    method addDomNodeInterfaces {} {
        my variable paymentGatewayInterface
        set paymentType [[::BasicPaymentTypeUtil::getInstance] get [$paymentGatewayInterface getName]]
        set paymentGatewayDomNodeFactoryInterface [$paymentType getPaymentGatewayDomNodeFactoryInterface]
        set domNodeInterface [$paymentGatewayDomNodeFactoryInterface getInstance $paymentGatewayInterface]
        my addDomNodeInterface $domNodeInterface
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to view payment gateway"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            return $error
        }
    }
}
jregisterclass {views.admin.payment.gateway.PaymentGatewayComponent} ::PaymentGatewayComponent

namespace eval ::PaymentGatewayComponent {
}


