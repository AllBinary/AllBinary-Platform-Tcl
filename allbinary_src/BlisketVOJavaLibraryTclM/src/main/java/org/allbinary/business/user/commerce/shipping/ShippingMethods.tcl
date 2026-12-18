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
# package org.allbinary.business.user.commerce.shipping

if {[info object isa class ::ShippingMethods]} {
    oo::define ::ShippingMethods superclass ::JObject
} else {
oo::class create ::ShippingMethods {
    superclass ::JObject
}
}

oo::define ::ShippingMethods {
    method initDefaults_ShippingMethods {} {
        my variable logUtil commonStrings shippingVector defaultShippingMethodInterface
        set logUtil {}
        set commonStrings {}
        set shippingVector {}
        set defaultShippingMethodInterface {}
    }
    method initFields_ShippingMethods {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {abeClientInformation storeFrontInterface} {
        my initDefaults_ShippingMethods
        next
        my initFields_ShippingMethods
        my jset defaultShippingMethodInterface [[::ShippingMethodsFactory new $abeClientInformation $storeFrontInterface] getDefaultInstance]
        my jset shippingVector [[::ShippingMethodsFactory new $abeClientInformation $storeFrontInterface] getInstance]
    }
    

    method get {} {
        return [my jget shippingVector]
    }
    

    method getShippingInterface {name} {
        my variable shippingVector
        set shipping {}
        set size [$shippingVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set shipping [$shippingVector get $index]
            if {[expr {[jcompareto $name [$shipping getName]] == 0}]} {
                return $shipping
            }
        }
        set error [string cat "Error Finding Shipping: " $name]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SHIPPINGERROR]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget EXCEPTION] [self] "getShippingInterface(String name)"
        }
        ::error [jexception Exception $error]
    }
    

    method getDefault {} {
        return [my jget defaultShippingMethodInterface]
    }
}
jregisterclass {org.allbinary.business.user.commerce.shipping.ShippingMethods} ::ShippingMethods {::ShippingMethodsInterface}

namespace eval ::ShippingMethods {
}


