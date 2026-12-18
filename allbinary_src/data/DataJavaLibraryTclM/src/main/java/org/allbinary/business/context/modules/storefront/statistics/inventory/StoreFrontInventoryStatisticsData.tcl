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
# package org.allbinary.business.context.modules.storefront.statistics.inventory

if {[info object isa class ::StoreFrontInventoryStatisticsData]} {
    oo::define ::StoreFrontInventoryStatisticsData superclass ::JObject
} else {
oo::class create ::StoreFrontInventoryStatisticsData {
    superclass ::JObject
}
}

oo::define ::StoreFrontInventoryStatisticsData {
    method initDefaults_StoreFrontInventoryStatisticsData {} {
        my variable NAME NUMBEROFITEMS TOTALVALUE
        set NAME {}
        set NUMBEROFITEMS {}
        set TOTALVALUE {}
    }
    method initFields_StoreFrontInventoryStatisticsData {} {
        my jset NAME "STOREFRONT_INVENTORY_STATISTICS_NAME"
        my jset NUMBEROFITEMS "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS"
        my jset TOTALVALUE "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE"
        return
    }
    
    
    constructor {} {
        my initDefaults_StoreFrontInventoryStatisticsData
        next
        my initFields_StoreFrontInventoryStatisticsData
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData} ::StoreFrontInventoryStatisticsData

namespace eval ::StoreFrontInventoryStatisticsData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StoreFrontInventoryStatisticsData new]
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
        return [::StoreFrontInventoryStatisticsData::staticGet_instance]
    }
}


