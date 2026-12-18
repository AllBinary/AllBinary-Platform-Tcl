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
# package org.allbinary.business.context.modules.storefront.statistics.orders.history

if {[info object isa class ::StoreFrontOrdersHistoryStatistics]} {
    oo::define ::StoreFrontOrdersHistoryStatistics superclass ::JObject
} else {
oo::class create ::StoreFrontOrdersHistoryStatistics {
    superclass ::JObject
}
}

oo::define ::StoreFrontOrdersHistoryStatistics {
    method initDefaults_StoreFrontOrdersHistoryStatistics {} {
        my variable numberOfOrdersLong subTotalMoney shippingCostMoney taxesMoney totalMoney
        set numberOfOrdersLong {}
        set subTotalMoney {}
        set shippingCostMoney {}
        set taxesMoney {}
        set totalMoney {}
    }
    method initFields_StoreFrontOrdersHistoryStatistics {} {
        
        
        
        
        
        return
    }
    
    constructor {storeFrontInterface} {
        my initDefaults_StoreFrontOrdersHistoryStatistics
        next
        my jset subTotalMoney [::Money new]
        my jset shippingCostMoney [::Money new]
        my jset taxesMoney [::Money new]
        my jset totalMoney [::Money new]
        set orderHistoryEntityInterface [::OrderHistoryEntityFactory::getInstance]
        set orderHistoryInterfaceVector [$orderHistoryEntityInterface getStoreOrders $storeFrontInterface]
        set numberOfOrders 0
        set orderHistoryInterface {}
        set size [$orderHistoryInterfaceVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set orderHistoryInterface [$orderHistoryInterfaceVector get $index]
            set numberOfOrders [jlong [expr {$numberOfOrders + 1}]]
            [my jget subTotalMoney] add [$orderHistoryInterface getSubTotal]
            [my jget shippingCostMoney] add [$orderHistoryInterface getShippingCost]
            [my jget taxesMoney] add [$orderHistoryInterface getTaxes]
            [my jget totalMoney] add [$orderHistoryInterface getTotal]
        }
        my jset numberOfOrdersLong $numberOfOrders
    }
    

    method getNumberOfOrders {} {
        return [my jget numberOfOrdersLong]
    }
    

    method getSubTotal {} {
        return [my jget subTotalMoney]
    }
    

    method getShippingCost {} {
        return [my jget shippingCostMoney]
    }
    

    method getTaxes {} {
        return [my jget taxesMoney]
    }
    

    method getTotal {} {
        return [my jget totalMoney]
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set storeFrontOrdersHistoryStatisticsData [::StoreFrontOrdersHistoryStatisticsData::getInstance]
        $hashMap put [$storeFrontOrdersHistoryStatisticsData jget NUMBEROFORDERS] [jstr [my getNumberOfOrders]]
        $hashMap put [$storeFrontOrdersHistoryStatisticsData jget SUBTOTAL] [jstr [my getSubTotal]]
        $hashMap put [$storeFrontOrdersHistoryStatisticsData jget SHIPPINGCOST] [jstr [my getShippingCost]]
        $hashMap put [$storeFrontOrdersHistoryStatisticsData jget TAXES] [jstr [my getTaxes]]
        $hashMap put [$storeFrontOrdersHistoryStatisticsData jget TOTAL] [jstr [my getTotal]]
        return $hashMap
    }
    

    method toVector {} {
        return {}
    }
    

    method getKey {} {
        return {}
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics} ::StoreFrontOrdersHistoryStatistics {::StoreFrontOrdersHistoryStatisticsInterface}

namespace eval ::StoreFrontOrdersHistoryStatistics {
}


