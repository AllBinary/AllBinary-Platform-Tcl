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

if {[info object isa class ::StoreFrontStatisticsInterface]} {
    oo::define ::StoreFrontStatisticsInterface superclass ::JObject
} else {
oo::class create ::StoreFrontStatisticsInterface {
    superclass ::JObject
}
}

oo::define ::StoreFrontStatisticsInterface {
    method initDefaults_StoreFrontStatisticsInterface {} {
    }
    method initFields_StoreFrontStatisticsInterface {} {
        return
    }
    

    method getAdvertisements {} {
        ::error [jexception AbstractMethodError getAdvertisements]
    }
    

    method getUsers {} {
        ::error [jexception AbstractMethodError getUsers]
    }
    

    method getInventory {} {
        ::error [jexception AbstractMethodError getInventory]
    }
    

    method getOrders {} {
        ::error [jexception AbstractMethodError getOrders]
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsInterface} ::StoreFrontStatisticsInterface

namespace eval ::StoreFrontStatisticsInterface {
}


