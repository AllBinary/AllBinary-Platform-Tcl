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

if {[info object isa class ::RealTimeStoreFrontStatistics]} {
    oo::define ::RealTimeStoreFrontStatistics superclass ::JObject
} else {
oo::class create ::RealTimeStoreFrontStatistics {
    superclass ::JObject
}
}

oo::define ::RealTimeStoreFrontStatistics {
    method initDefaults_RealTimeStoreFrontStatistics {} {
        my variable storeFrontAdvertisementsStatisticsInterface storeFrontUsersStatisticsInterface storeFrontInventoryStatisticsInterface storeFrontOrderHistoryStatisticsInterface
        set storeFrontAdvertisementsStatisticsInterface {}
        set storeFrontUsersStatisticsInterface {}
        set storeFrontInventoryStatisticsInterface {}
        set storeFrontOrderHistoryStatisticsInterface {}
    }
    method initFields_RealTimeStoreFrontStatistics {} {
        
        
        
        
        return
    }
    
    constructor {storeFrontInterface} {
        my initDefaults_RealTimeStoreFrontStatistics
        next
        my jset storeFrontAdvertisementsStatisticsInterface [::StoreFrontAdvertisementsStatistics new $storeFrontInterface]
        my jset storeFrontUsersStatisticsInterface [::StoreFrontUsersStatistics new $storeFrontInterface]
        my jset storeFrontInventoryStatisticsInterface [::StoreFrontInventoryStatistics new $storeFrontInterface]
        my jset storeFrontOrderHistoryStatisticsInterface [::StoreFrontOrdersHistoryStatistics new $storeFrontInterface]
    }
    

    method getAdvertisements {} {
        return [my jget storeFrontAdvertisementsStatisticsInterface]
    }
    

    method getUsers {} {
        return [my jget storeFrontUsersStatisticsInterface]
    }
    

    method getInventory {} {
        return [my jget storeFrontInventoryStatisticsInterface]
    }
    

    method getOrders {} {
        return [my jget storeFrontOrderHistoryStatisticsInterface]
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics} ::RealTimeStoreFrontStatistics {::StoreFrontStatisticsInterface}

namespace eval ::RealTimeStoreFrontStatistics {
}


