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
# package views.admin.payment.gateways
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PaymentGatewayViewAbstract}

if {[info object isa class ::SelectExistingView]} {
    oo::define ::SelectExistingView superclass ::PaymentGatewayViewAbstract
} else {
oo::class create ::SelectExistingView {
    superclass ::PaymentGatewayViewAbstract
}
}

oo::define ::SelectExistingView {
    method initDefaults_SelectExistingView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_SelectExistingView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_SelectExistingView
        next $transformInfoInterface
        my initFields_SelectExistingView
    }
    

    method view {} {
        try {
            set paymentGatewayEntityInterface [::PaymentGatewayEntityFactory::getInstance]
            set existingGateways [$paymentGatewayEntityInterface findPaymentTypeVectorByStore [[my getPaymentGatewayPrimaryKey] getStoreName]]
            return [[::PaymentGatewaysView new [my getTransformInfoInterface] $existingGateways] view]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.admin.payment.gateways.SelectExistingView} ::SelectExistingView

namespace eval ::SelectExistingView {
}


