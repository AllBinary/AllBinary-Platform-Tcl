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

if {[info object isa class ::PaymentTypeUtil]} {
    oo::define ::PaymentTypeUtil superclass ::JObject
} else {
oo::class create ::PaymentTypeUtil {
    superclass ::JObject
}
}

oo::define ::PaymentTypeUtil {
    method initDefaults_PaymentTypeUtil {} {
        my variable logUtil commonStrings PAYMENTGATEWAYFILEPATHSTRING SHIPPINGMETHODSFILENAME defaultName paymentTypeVector
        set logUtil {}
        set commonStrings {}
        set PAYMENTGATEWAYFILEPATHSTRING {}
        set SHIPPINGMETHODSFILENAME {}
        set defaultName {}
        set paymentTypeVector {}
    }
    method initFields_PaymentTypeUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        my jset SHIPPINGMETHODSFILENAME "paymentGatewayTypes.xml"
        my jset defaultName {}
        my jset paymentTypeVector [::BasicArrayListD new]
        return
    }
    
    
    
    constructor {} {
        my initDefaults_PaymentTypeUtil
        next
        my initFields_PaymentTypeUtil
        set stringBuffer [::StringMaker new]
        set sep [[::AbPathData::getInstance] jget SEPARATOR]
        $stringBuffer append $sep
        $stringBuffer append "generic"
        $stringBuffer append $sep
        $stringBuffer append "user"
        $stringBuffer append $sep
        $stringBuffer append "commerce"
        $stringBuffer append $sep
        $stringBuffer append "money"
        $stringBuffer append $sep
        $stringBuffer append "payment"
        $stringBuffer append $sep
        $stringBuffer append "gateway"
        $stringBuffer append $sep
        my jset PAYMENTGATEWAYFILEPATHSTRING [jstr $stringBuffer]
    }
    

    method add {paymentType} {
        [my jget paymentTypeVector] add $paymentType
    }
    

    method get {paymentTypeString} {
        my variable paymentTypeVector
        set size [$paymentTypeVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set paymentType [$paymentTypeVector get $i]
            if {[expr {[[[$paymentType getBasicPaymentType] getName] compareTo $paymentTypeString] == 0}]} {
                return $paymentType
            }
        }
        ::error [jexception Exception [string cat "Unknown PaymentType: " $paymentTypeString]]
    }
    

    method initDefault {storeName} {
        my variable logUtil defaultName
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENT]]} {
            $logUtil putF [string cat "initDefault Payment: " $defaultName] [self] "initDefault"
        }
        if {[[::StringValidationUtil::getInstance] isEmpty $defaultName]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [::URLGLOBALS::getMainPath]
            $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
            $stringBuffer append $storeName
            $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
            $stringBuffer append [my jget PAYMENTGATEWAYFILEPATHSTRING]
            set abPath [::AbPath new [jstr $stringBuffer] [my jget SHIPPINGMETHODSFILENAME]]
            set data [[::CryptFileReader new [[::TransformInfoObjectConfigData::getInstance] jget UNCRYPTED_EXTENSION] [[::TransformInfoObjectConfigData::getInstance] jget ENCRYPTED_EXTENSION]] get $abPath]
            set document [::DomDocumentHelper::create $data]
            set nodeList [$document getElementsByTagName [::PaymentGatewaysData::staticGet_NAME]]
            for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
                set node [$nodeList item $index]
                set defaultPaymentGatewayNode [::DomSearchHelper::getNode [[::EntryData::getInstance] jget DEFAULT] [$node getChildNodes]]
                set defaultPaymentGatewayNodeValue [::DomNodeHelper::getTextNodeValue $defaultPaymentGatewayNode]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENT]]} {
                    $logUtil putF [string cat "DefaultPaymentGatewayNodeValue: " $defaultPaymentGatewayNodeValue] [self] "initDefault"
                }
                if {[expr {![[::StringValidationUtil::getInstance] isEmpty $defaultPaymentGatewayNodeValue]}]} {
                    my jset defaultName $defaultPaymentGatewayNodeValue
                }
            }
        }
    }
    

    method getDefault {storeName} {
        my variable defaultName
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENT]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "getDefault"
        }
        my initDefault $storeName
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $defaultName]}]} {
            return [my get $defaultName]
        }
        ::error [jexception Exception [string cat "No Default: " $defaultName]]
    }
    

    method isContain {paymentType} {
        return [[my jget paymentTypeVector] contains $paymentType]
    }
    

    method difference {a_PaymentTypeVector} {
        my variable paymentTypeVector
        set diff [::BasicArrayListD new]
        set size [$paymentTypeVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set paymentType [$paymentTypeVector get $i]
            if {[expr {![$a_PaymentTypeVector contains $paymentType]}]} {
                $diff add $paymentType
            }
        }
        return $diff
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil} ::PaymentTypeUtil

namespace eval ::PaymentTypeUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        jclinit
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PaymentTypeUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        jclinit
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    variable jclinitDone 0
    proc jclinit {} {
        variable jclinitDone
        if {$jclinitDone} {return}
        set jclinitDone 1
        # Java static initializer
        return
    }
    proc getInstance {} {
        return [::PaymentTypeUtil::staticGet_instance]
    }
}


