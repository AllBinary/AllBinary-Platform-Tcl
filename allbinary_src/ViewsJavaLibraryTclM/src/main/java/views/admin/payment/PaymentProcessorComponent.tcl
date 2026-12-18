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
# package views.admin.payment
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::PaymentProcessorComponent]} {
    oo::define ::PaymentProcessorComponent superclass ::HttpStoreComponentView
} else {
oo::class create ::PaymentProcessorComponent {
    superclass ::HttpStoreComponentView
}
}

oo::define ::PaymentProcessorComponent {
    method initDefaults_PaymentProcessorComponent {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PaymentProcessorComponent {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_PaymentProcessorComponent
        next $transformInfoInterface
        my initFields_PaymentProcessorComponent
    }
    

    method addDomNodeInterfaces {} {
        set paymentProcessorInterface [[::PaymentProcessorInterfaceFactory::getInstance] getInstance [my getTransformInfoInterface]]
        $paymentProcessorInterface process
        set httpTransformInfoInterface [my getTransformInfoInterface]
        [$httpTransformInfoInterface getWeblisketSession] removeBasket
        my addDomNodeInterface $paymentProcessorInterface
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.admin.payment.PaymentProcessorComponent} ::PaymentProcessorComponent

namespace eval ::PaymentProcessorComponent {
}


