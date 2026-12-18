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

if {[info object isa class ::StoreFrontOrdersHistoryStatisticsData]} {
    oo::define ::StoreFrontOrdersHistoryStatisticsData superclass ::JObject
} else {
oo::class create ::StoreFrontOrdersHistoryStatisticsData {
    superclass ::JObject
}
}

oo::define ::StoreFrontOrdersHistoryStatisticsData {
    method initDefaults_StoreFrontOrdersHistoryStatisticsData {} {
        my variable NAME NUMBEROFORDERS SUBTOTAL SHIPPINGCOST TAXES TOTAL
        set NAME {}
        set NUMBEROFORDERS {}
        set SUBTOTAL {}
        set SHIPPINGCOST {}
        set TAXES {}
        set TOTAL {}
    }
    method initFields_StoreFrontOrdersHistoryStatisticsData {} {
        my jset NAME "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME"
        my jset NUMBEROFORDERS "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS"
        my jset SUBTOTAL "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL"
        my jset SHIPPINGCOST "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST"
        my jset TAXES "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES"
        my jset TOTAL "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL"
        return
    }
    
    
    constructor {} {
        my initDefaults_StoreFrontOrdersHistoryStatisticsData
        next
        my initFields_StoreFrontOrdersHistoryStatisticsData
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData} ::StoreFrontOrdersHistoryStatisticsData

namespace eval ::StoreFrontOrdersHistoryStatisticsData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StoreFrontOrdersHistoryStatisticsData new]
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
        return [::StoreFrontOrdersHistoryStatisticsData::staticGet_instance]
    }
}


