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
# package org.allbinary.business.context.modules.storefront.statistics

if {[info object isa class ::StoreFrontStatisticsData]} {
    oo::define ::StoreFrontStatisticsData superclass ::JObject
} else {
oo::class create ::StoreFrontStatisticsData {
    superclass ::JObject
}
}

oo::define ::StoreFrontStatisticsData {
    method initDefaults_StoreFrontStatisticsData {} {
        my variable NAME
        set NAME {}
    }
    method initFields_StoreFrontStatisticsData {} {
        my jset NAME "STOREFRONT_STATISTICS_NAME"
        return
    }
    
    
    constructor {} {
        my initDefaults_StoreFrontStatisticsData
        next
        my initFields_StoreFrontStatisticsData
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsData} ::StoreFrontStatisticsData

namespace eval ::StoreFrontStatisticsData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StoreFrontStatisticsData new]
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
        return [::StoreFrontStatisticsData::staticGet_instance]
    }
}


