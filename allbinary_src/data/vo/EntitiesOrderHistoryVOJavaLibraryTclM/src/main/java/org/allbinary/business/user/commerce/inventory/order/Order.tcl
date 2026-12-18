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
# package org.allbinary.business.user.commerce.inventory.order

if {[info object isa class ::Order]} {
    oo::define ::Order superclass ::JObject
} else {
oo::class create ::Order {
    superclass ::JObject
}
}

oo::define ::Order {
    method initDefaults_Order {} {
        my variable basket paymentMethod shippingType storeName special id userComment userCancelComment storeComment storeCancelComment
        set basket {}
        set paymentMethod {}
        set shippingType {}
        set storeName {}
        set special {}
        set id {}
        set userComment {}
        set userCancelComment {}
        set storeComment {}
        set storeCancelComment {}
    }
    method initFields_Order {} {
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_Order
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs basket
                lappend jctorCalls [list jctor_Order_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 6} {
                lassign $jctorArgs storeName basket id shippingType special paymentMethod
                lappend jctorCalls [list jctor_Order_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching Order constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_Order_1 {basket} {
        my jset basket $basket
        my jset id {}
        my jset shippingType [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    
    method jctor_Order_2 {storeName basket id shippingType special paymentMethod} {
        my jset storeName $storeName
        my jset basket $basket
        my jset id $id
        my jset shippingType $shippingType
        my jset special $special
        my jset paymentMethod $paymentMethod
    }
    

    method isIdValid {} {
        if {[expr {[expr {[expr {[expr {[my getId] eq {}}] || [expr {[jcompareto [my getId] [[::StringUtil::getInstance] jget EMPTY_STRING]] == 0}]}] || [expr {[string length [my getId]] > [::OrderHistoryData::staticGet_MAXIDLEN]}]}] || [expr {![[::StringValidationUtil::getInstance] isNumber [my getId]]}]}]} {
            return false
        }
        return true
    }
    

    method isValid {} {
        return true
    }
    

    method getIdValidationInfo {} {
        set EMPTY_STRING [[::StringUtil::getInstance] jget EMPTY_STRING]
        if {[expr {[expr {[expr {[expr {[my getId] eq {}}] || [expr {[jcompareto [my getId] $EMPTY_STRING] == 0}]}] || [expr {[string length [my getId]] > [::OrderHistoryData::staticGet_MAXIDLEN]}]}] || [expr {![[::StringValidationUtil::getInstance] isNumber [my getId]]}]}]} {
            return [string cat [string cat "Please enter a valid order Id < " [jstr [::OrderHistoryData::staticGet_MAXIDLEN]]] " digits in length.<br>"]
        }
        return $EMPTY_STRING
    }
    

    method setShippingMethod {shippingType} {
        my jset shippingType $shippingType
    }
    

    method setPaymentMethod {value} {
        my jset paymentMethod $value
    }
    

    method setSpecial {special} {
        my jset special $special
    }
    

    method setId {value} {
        my jset id $value
    }
    

    method setStoreName {value} {
        my jset storeName $value
    }
    

    method setUserComments {value} {
        my jset userComment $value
    }
    

    method setUserCancelComments {value} {
        my jset userCancelComment $value
    }
    

    method setStoreComments {value} {
        my jset storeComment $value
    }
    

    method setStoreCancelComments {value} {
        my jset storeCancelComment $value
    }
    

    method getBasket {} {
        return [my jget basket]
    }
    

    method getShippingMethod {} {
        return [my jget shippingType]
    }
    

    method getPaymentMethod {} {
        return [my jget paymentMethod]
    }
    

    method getSpecial {} {
        return [my jget special]
    }
    

    method getId {} {
        return [my jget id]
    }
    

    method getStoreName {} {
        return [my jget storeName]
    }
    

    method getUserComments {} {
        return [my jget userComment]
    }
    

    method getUserCancelComments {} {
        return [my jget userCancelComment]
    }
    

    method getStoreComments {} {
        return [my jget storeComment]
    }
    

    method getStoreCancelComments {} {
        return [my jget storeCancelComment]
    }
    

    method reviewOrder {paymentMethod} {
        return "Create your own Order.reviewOrder"
    }
    

    method viewOrder {paymentMethod} {
        return "Create your own Order.viewOrder"
    }
    

    method emailOrder {userName paymentMethod storeFrontInterface} {
        return "Create your own Order.emailOrder"
    }
    

    method toHashMapOrder {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::PaymentData::staticGet_METHOD] [my jget paymentMethod]
        $hashMap put [::ShippingMethodData::staticGet_NAME] [my jget shippingType]
        $hashMap put [[::StoreFrontData::getInstance] jget NAME] [my jget storeName]
        $hashMap put [[::EntryData::getInstance] jget SPECIAL] [my jget special]
        $hashMap put [::OrderData::staticGet_ID] [my jget id]
        $hashMap put [::OrderData::staticGet_CUSTOMERCOMMENT] [my jget userComment]
        $hashMap put [::OrderData::staticGet_CUSTOMERCANCELCOMMENT] [my jget userCancelComment]
        $hashMap put [::OrderData::staticGet_STORECOMMENT] [my jget storeComment]
        $hashMap put [::OrderData::staticGet_STORECANCELCOMMENT] [my jget storeCancelComment]
        return $hashMap
    }
    

    method toXmlNode {document} {
        set hashMap [my toHashMapOrder]
        set keySet [$hashMap keySet]
        set keyArray [$keySet toArray]
        set size [$keyArray length]
        set node [$document createElement [::OrderData::staticGet_ORDER]]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set name [$keyArray get $i]
            set value [$hashMap get $name]
            set value [[::StringUtil::getInstance] getNonNull $value]
            $node appendChild [::ModDomHelper::createNameValueNodes $document $name $value]
        }
        return $node
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.order.Order} ::Order {::OrderInterface ::Serializable}

namespace eval ::Order {
}


