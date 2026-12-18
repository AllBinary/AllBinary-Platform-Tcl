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

if {[info object isa class ::OrderProcessorUtil]} {
    oo::define ::OrderProcessorUtil superclass ::JObject
} else {
oo::class create ::OrderProcessorUtil {
    superclass ::JObject
}
}

oo::define ::OrderProcessorUtil {
    method initDefaults_OrderProcessorUtil {} {
        my variable ORDER_PROCESSED
        set ORDER_PROCESSED {}
    }
    method initFields_OrderProcessorUtil {} {
        my jset ORDER_PROCESSED "Order Processed"
        return
    }

    constructor {} {
        my initDefaults_OrderProcessorUtil
        next
        my initFields_OrderProcessorUtil
    }
    
    

    method process {userName order} {
        set orderItems [::OrderItemsEntity new]
        set orderHistory [::OrderHistoryEntity new]
        $order setId [[::OrderIdGenerator new] getNext]
        $orderItems insert $userName $order
        $orderHistory insert $userName $order
        return [my jget ORDER_PROCESSED]
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.order.OrderProcessorUtil} ::OrderProcessorUtil

namespace eval ::OrderProcessorUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OrderProcessorUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::OrderProcessorUtil::staticGet_instance]
    }
}


