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
# package org.allbinary.data.tables.user.commerce.inventory.order

if {[info object isa class ::OrderItemsEntityInterface]} {
    oo::define ::OrderItemsEntityInterface superclass ::JObject
} else {
oo::class create ::OrderItemsEntityInterface {
    superclass ::JObject
}
}

oo::define ::OrderItemsEntityInterface {
    method initDefaults_OrderItemsEntityInterface {} {
    }
    method initFields_OrderItemsEntityInterface {} {
        return
    }
    

    method setStatus {orderId groupId status} {
        ::error [jexception AbstractMethodError setStatus]
    }
    

    method isEverythingShipped {orderId} {
        ::error [jexception AbstractMethodError isEverythingShipped]
    }
    

    method getBasketReview {orderId} {
        ::error [jexception AbstractMethodError getBasketReview]
    }
    
    method insert {args} {
        if {[llength $args] == 2} {
            lassign $args userName order
        ::error [jexception AbstractMethodError insert]
            return
        }
        if {[llength $args] == 1} {
            lassign $args values
        ::error [jexception AbstractMethodError insert]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityInterface} ::OrderItemsEntityInterface {::BasicDataTableInterface}

namespace eval ::OrderItemsEntityInterface {
}


