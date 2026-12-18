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
# package org.allbinary.business.context.modules.storefront.statistics.orders

if {[info object isa class ::StoreFrontOrdersStatisticsData]} {
    oo::define ::StoreFrontOrdersStatisticsData superclass ::JObject
} else {
oo::class create ::StoreFrontOrdersStatisticsData {
    superclass ::JObject
}
}

oo::define ::StoreFrontOrdersStatisticsData {
    method initDefaults_StoreFrontOrdersStatisticsData {} {
        my variable NAME
        set NAME {}
    }
    method initFields_StoreFrontOrdersStatisticsData {} {
        my jset NAME "STOREFRONT_ORDERS_STATISTICS_NAME"
        return
    }
    
    
    constructor {} {
        my initDefaults_StoreFrontOrdersStatisticsData
        next
        my initFields_StoreFrontOrdersStatisticsData
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.orders.StoreFrontOrdersStatisticsData} ::StoreFrontOrdersStatisticsData

namespace eval ::StoreFrontOrdersStatisticsData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StoreFrontOrdersStatisticsData new]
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
        return [::StoreFrontOrdersStatisticsData::staticGet_instance]
    }
}


