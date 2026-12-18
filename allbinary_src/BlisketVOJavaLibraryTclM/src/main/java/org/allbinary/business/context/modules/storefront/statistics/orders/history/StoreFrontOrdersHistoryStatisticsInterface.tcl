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

if {[info object isa class ::StoreFrontOrdersHistoryStatisticsInterface]} {
    oo::define ::StoreFrontOrdersHistoryStatisticsInterface superclass ::JObject
} else {
oo::class create ::StoreFrontOrdersHistoryStatisticsInterface {
    superclass ::JObject
}
}

oo::define ::StoreFrontOrdersHistoryStatisticsInterface {
    method initDefaults_StoreFrontOrdersHistoryStatisticsInterface {} {
    }
    method initFields_StoreFrontOrdersHistoryStatisticsInterface {} {
        return
    }
    

    method getNumberOfOrders {} {
        ::error [jexception AbstractMethodError getNumberOfOrders]
    }
    

    method getSubTotal {} {
        ::error [jexception AbstractMethodError getSubTotal]
    }
    

    method getShippingCost {} {
        ::error [jexception AbstractMethodError getShippingCost]
    }
    

    method getTaxes {} {
        ::error [jexception AbstractMethodError getTaxes]
    }
    

    method getTotal {} {
        ::error [jexception AbstractMethodError getTotal]
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface} ::StoreFrontOrdersHistoryStatisticsInterface {::TableMappingInterface}

namespace eval ::StoreFrontOrdersHistoryStatisticsInterface {
}


