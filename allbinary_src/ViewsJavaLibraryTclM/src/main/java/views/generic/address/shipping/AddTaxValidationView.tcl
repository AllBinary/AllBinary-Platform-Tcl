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
# package views.generic.address.shipping
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ShippingAddressView}

if {[info object isa class ::AddTaxValidationView]} {
    oo::define ::AddTaxValidationView superclass ::ShippingAddressView
} else {
oo::class create ::AddTaxValidationView {
    superclass ::ShippingAddressView
}
}

oo::define ::AddTaxValidationView {
    method initDefaults_AddTaxValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_AddTaxValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_AddTaxValidationView
        next $transformInfoInterface
        my initFields_AddTaxValidationView
    }
    
    method isValid {args} {
        if {[llength $args] == 0} {
        try {
            my jset streetAddress [::StreetAddress new [my getRequest]]
            set storeFrontInterface [::StoreFrontFactory::getInstance [[my getTransformInfoInterface] getStoreName]]
            set taxInterface [[::TaxFactory::getInstance] getInstance [my jget abeClientInformation] $storeFrontInterface]
            if {[expr {$taxInterface eq {}}]} {
                return false
            }
            if {[expr {[$taxInterface isValid [my jget streetAddress] $storeFrontInterface] == false}]} {
                return false
            }
            set billingAddressesEntity [::ShippingAddressesEntity new [[my getWeblisketSession] getUserName]]
            set streetAddressList [$billingAddressesEntity get]
            if {[expr {$streetAddressList eq {}}]} {
                return false
            }
            set size [$streetAddressList size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set aStreetAddress [$streetAddressList get $index]
                if {[expr {[[$aStreetAddress getName] compareTo [::ShippingAddressData::staticGet_TAX]] == 0}]} {
                    return false
                }
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to validate" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
            return
        }
        return [next {*}$args]
    }
    

    method validationInfo {} {
        try {
            set stringBuffer [::StringMaker new]
            set storeFrontInterface [::StoreFrontFactory::getInstance [[my getTransformInfoInterface] getStoreName]]
            set taxInterface [[::TaxFactory::getInstance] getInstance [my jget abeClientInformation] $storeFrontInterface]
            if {[expr {$taxInterface eq {}}]} {
                $stringBuffer append "Unable to Load Tax Component<br/>"
            } else {
                if {[expr {[$taxInterface isValid [my jget streetAddress] $storeFrontInterface] == false}]} {
                    $stringBuffer append "Unable to validate address with Tax Component<br/>"
                }
            }
            set billingAddressesEntity [::ShippingAddressesEntity new [[my getWeblisketSession] getUserName]]
            set streetAddressList [$billingAddressesEntity get]
            set size [$streetAddressList size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set aStreetAddress [$streetAddressList get $index]
                if {[expr {[[$aStreetAddress getName] compareTo [::ShippingAddressData::staticGet_TAX]] == 0}]} {
                    $stringBuffer append "Not a valid tax location<br/>"
                }
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to create validateInfo" [self] "validationInfo()" $e
            }
            return "Error Creating ValidationInfo"
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.generic.address.shipping.AddTaxValidationView} ::AddTaxValidationView {::ValidationComponentInterface}

namespace eval ::AddTaxValidationView {
}


