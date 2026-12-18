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
# package org.allbinary.business.context.modules.storefront.statistics.users

if {[info object isa class ::StoreFrontUsersStatisticsData]} {
    oo::define ::StoreFrontUsersStatisticsData superclass ::JObject
} else {
oo::class create ::StoreFrontUsersStatisticsData {
    superclass ::JObject
}
}

oo::define ::StoreFrontUsersStatisticsData {
    method initDefaults_StoreFrontUsersStatisticsData {} {
        my variable NAME NUMBEROFUSERS
        set NAME {}
        set NUMBEROFUSERS {}
    }
    method initFields_StoreFrontUsersStatisticsData {} {
        my jset NAME "STOREFRONT_USERS_STATISTICS_NAME"
        my jset NUMBEROFUSERS "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS"
        return
    }
    
    constructor {} {
        my initDefaults_StoreFrontUsersStatisticsData
        next
        my initFields_StoreFrontUsersStatisticsData
    }
    
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsData} ::StoreFrontUsersStatisticsData

namespace eval ::StoreFrontUsersStatisticsData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StoreFrontUsersStatisticsData new]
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
        return [::StoreFrontUsersStatisticsData::staticGet_instance]
    }
}


