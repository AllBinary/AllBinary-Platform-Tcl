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

if {[info object isa class ::StoreFrontInventoryStatisticsInterface]} {
    oo::define ::StoreFrontInventoryStatisticsInterface superclass ::JObject
} else {
oo::class create ::StoreFrontInventoryStatisticsInterface {
    superclass ::JObject
}
}

oo::define ::StoreFrontInventoryStatisticsInterface {
    method initDefaults_StoreFrontInventoryStatisticsInterface {} {
    }
    method initFields_StoreFrontInventoryStatisticsInterface {} {
        return
    }
    

    method getNumber {} {
        ::error [jexception AbstractMethodError getNumber]
    }
    

    method getTotal {} {
        ::error [jexception AbstractMethodError getTotal]
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface} ::StoreFrontInventoryStatisticsInterface {::TableMappingInterface}

namespace eval ::StoreFrontInventoryStatisticsInterface {
}


