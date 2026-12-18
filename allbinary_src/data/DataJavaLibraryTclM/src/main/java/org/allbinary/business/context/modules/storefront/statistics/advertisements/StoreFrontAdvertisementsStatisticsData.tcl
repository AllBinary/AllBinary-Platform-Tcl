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
# package org.allbinary.business.context.modules.storefront.statistics.advertisements

if {[info object isa class ::StoreFrontAdvertisementsStatisticsData]} {
    oo::define ::StoreFrontAdvertisementsStatisticsData superclass ::JObject
} else {
oo::class create ::StoreFrontAdvertisementsStatisticsData {
    superclass ::JObject
}
}

oo::define ::StoreFrontAdvertisementsStatisticsData {
    method initDefaults_StoreFrontAdvertisementsStatisticsData {} {
        my variable NAME
        set NAME {}
    }
    method initFields_StoreFrontAdvertisementsStatisticsData {} {
        my jset NAME "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME"
        return
    }
    
    
    constructor {} {
        my initDefaults_StoreFrontAdvertisementsStatisticsData
        next
        my initFields_StoreFrontAdvertisementsStatisticsData
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsData} ::StoreFrontAdvertisementsStatisticsData

namespace eval ::StoreFrontAdvertisementsStatisticsData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StoreFrontAdvertisementsStatisticsData new]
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
        return [::StoreFrontAdvertisementsStatisticsData::staticGet_instance]
    }
}


