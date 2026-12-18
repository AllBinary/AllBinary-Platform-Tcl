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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::PaymentGatewaysView]} {
    oo::define ::PaymentGatewaysView superclass ::HttpStoreComponentView
} else {
oo::class create ::PaymentGatewaysView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::PaymentGatewaysView {
    method initDefaults_PaymentGatewaysView {} {
        my variable logUtil paymentGatewayVector
        set logUtil {}
        set paymentGatewayVector {}
    }
    method initFields_PaymentGatewaysView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface gatewayVector} {
        my initDefaults_PaymentGatewaysView
        next $transformInfoInterface
        my initFields_PaymentGatewaysView
        my jset paymentGatewayVector $gatewayVector
    }
    

    method toXmlNode {document} {
        my variable paymentGatewayVector
        try {
            set storeName [[my getTransformInfoInterface] getStoreName]
            set paymentGatewaysNode [$document createElement [::PaymentGatewaysData::staticGet_NAME]]
            set size [$paymentGatewayVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set paymentType [$paymentGatewayVector get $index]
                set hashMap [$paymentType toHashMap]
                $hashMap put [[::EntryData::getInstance] jget DEFAULT] [[[[::PaymentTypeUtil::getInstance] getDefault $storeName] getBasicPaymentType] getName]
                set paymentGatewayNode [::ModDomHelper::createNodeWithValueNodes $document [jstr [::PaymentGatewayData::staticGet_NAME]] $hashMap]
                $paymentGatewaysNode appendChild $paymentGatewayNode
            }
            return $paymentGatewaysNode
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XSLLOGGINGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
            }
            ::error $e
        }
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [self]
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to view payment gateways"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            return $error
        }
    }
}
jregisterclass {views.admin.payment.gateways.PaymentGatewaysView} ::PaymentGatewaysView {::DomNodeInterface}

namespace eval ::PaymentGatewaysView {
}


