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

if {[info object isa class ::StoreFrontAdvertisementsStatistics]} {
    oo::define ::StoreFrontAdvertisementsStatistics superclass ::JObject
} else {
oo::class create ::StoreFrontAdvertisementsStatistics {
    superclass ::JObject
}
}

oo::define ::StoreFrontAdvertisementsStatistics {
    method initDefaults_StoreFrontAdvertisementsStatistics {} {
    }
    method initFields_StoreFrontAdvertisementsStatistics {} {
        return
    }
    
    constructor {storeFrontInterface} {
        next
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        return $hashMap
    }
    

    method toVector {} {
        return {}
    }
    

    method getKey {} {
        return {}
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatistics} ::StoreFrontAdvertisementsStatistics {::StoreFrontAdvertisementsStatisticsInterface}

namespace eval ::StoreFrontAdvertisementsStatistics {
}


