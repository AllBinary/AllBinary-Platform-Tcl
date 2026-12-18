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

if {[info object isa class ::OrderHistoryEntityInterface]} {
    oo::define ::OrderHistoryEntityInterface superclass ::JObject
} else {
oo::class create ::OrderHistoryEntityInterface {
    superclass ::JObject
}
}

oo::define ::OrderHistoryEntityInterface {
    method initDefaults_OrderHistoryEntityInterface {} {
    }
    method initFields_OrderHistoryEntityInterface {} {
        return
    }
    

    method insert {userName order} {
        ::error [jexception AbstractMethodError insert]
    }
    
    method setStatus {args} {
        if {[llength $args] == 2} {
            lassign $args orderId status
        ::error [jexception AbstractMethodError setStatus]
            return
        }
        return [next {*}$args]
    }
    
    method setPaymentMethod {args} {
        if {[llength $args] == 2} {
            lassign $args orderId status
        ::error [jexception AbstractMethodError setPaymentMethod]
            return
        }
        return [next {*}$args]
    }
    

    method getStoreOrders {storeFrontInterface} {
        ::error [jexception AbstractMethodError getStoreOrders]
    }
    
    method getOrders {args} {
        if {[llength $args] == 1} {
            lassign $args userName
        ::error [jexception AbstractMethodError getOrders]
            return
        }
        if {[llength $args] == 3} {
            lassign $args status fromDate toDate
        ::error [jexception AbstractMethodError getOrders]
            return
        }
        return [next {*}$args]
    }
    
    

    method getOrder {id} {
        ::error [jexception AbstractMethodError getOrder]
    }
    

    method update {whereHashMap orderHashMap} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface} ::OrderHistoryEntityInterface {::BasicDataTableInterface}

namespace eval ::OrderHistoryEntityInterface {
}


