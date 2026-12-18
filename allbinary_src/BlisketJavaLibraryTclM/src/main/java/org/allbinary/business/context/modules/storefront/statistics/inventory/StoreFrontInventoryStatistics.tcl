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

if {[info object isa class ::StoreFrontInventoryStatistics]} {
    oo::define ::StoreFrontInventoryStatistics superclass ::JObject
} else {
oo::class create ::StoreFrontInventoryStatistics {
    superclass ::JObject
}
}

oo::define ::StoreFrontInventoryStatistics {
    method initDefaults_StoreFrontInventoryStatistics {} {
        my variable totalNumberOfItems totalInventorySaleValueMoney
        set totalNumberOfItems 0
        set totalInventorySaleValueMoney {}
    }
    method initFields_StoreFrontInventoryStatistics {} {
        
        
        return
    }
    
    constructor {storeFrontInterface} {
        my initDefaults_StoreFrontInventoryStatistics
        next
        my jset totalInventorySaleValueMoney [::Money new]
        set inventoryEntityInterface [[::InventoryEntityFactory::getInstance] getInventoryEntityInstance]
        set itemVector [$inventoryEntityInterface getItems $storeFrontInterface]
        set size [$itemVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set itemInterface [$itemVector get $index]
            set numberInStock [junbox [jstr [$itemInterface getNumber]] intValue]
            my jset totalNumberOfItems [jlong [expr {[my jget totalNumberOfItems] + $numberInStock}]]
            set itemPriceMoney [$itemInterface getPrice]
            $itemPriceMoney multiply $numberInStock
            [my jget totalInventorySaleValueMoney] add [jstr $itemPriceMoney]
        }
    }
    

    method getNumber {} {
        return [my jget totalNumberOfItems]
    }
    

    method getTotal {} {
        return [my jget totalInventorySaleValueMoney]
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [[::StoreFrontInventoryStatisticsData::getInstance] jget NUMBEROFITEMS] [jstr [my getNumber]]
        $hashMap put [[::StoreFrontInventoryStatisticsData::getInstance] jget TOTALVALUE] [jstr [my getTotal]]
        return $hashMap
    }
    

    method toVector {} {
        return {}
    }
    

    method getKey {} {
        return {}
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics} ::StoreFrontInventoryStatistics {::StoreFrontInventoryStatisticsInterface}

namespace eval ::StoreFrontInventoryStatistics {
}


