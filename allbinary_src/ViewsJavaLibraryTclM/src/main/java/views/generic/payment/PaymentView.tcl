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
# package views.generic.payment
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::PaymentView]} {
    oo::define ::PaymentView superclass ::HttpStoreComponentView
} else {
oo::class create ::PaymentView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::PaymentView {
    method initDefaults_PaymentView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PaymentView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_PaymentView
        next $transformInfoInterface
        my initFields_PaymentView
    }
    

    method toXmlNode {document} {
        try {
            set paymentNode [$document createElement [::PaymentData::staticGet_PAYMENT]]
            $document appendChild $paymentNode
            set paymentVector [[[::PaymentEntityFactory::getInstance] getPaymentEntityInstance] get [[my getWeblisketSession] getUserName]]
            set size [$paymentVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set payment [$paymentVector get $index]
                $paymentNode appendChild [$payment toXmlNode $document]
            }
            return $paymentNode
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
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
            set error "Failed to view Payment"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            return $error
        }
    }
}
jregisterclass {views.generic.payment.PaymentView} ::PaymentView {::DomNodeInterface}

namespace eval ::PaymentView {
}


