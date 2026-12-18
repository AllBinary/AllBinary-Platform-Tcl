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

if {[info object isa class ::StoreFrontInventoryStatisticsView]} {
    oo::define ::StoreFrontInventoryStatisticsView superclass ::JObject
} else {
oo::class create ::StoreFrontInventoryStatisticsView {
    superclass ::JObject
}
}

oo::define ::StoreFrontInventoryStatisticsView {
    method initDefaults_StoreFrontInventoryStatisticsView {} {
        my variable storeFrontInventoryStatisticsInterface
        set storeFrontInventoryStatisticsInterface {}
    }
    method initFields_StoreFrontInventoryStatisticsView {} {
        
        return
    }
    
    constructor {storeFrontInventoryStatisticsInterface} {
        my initDefaults_StoreFrontInventoryStatisticsView
        next
        my jset storeFrontInventoryStatisticsInterface $storeFrontInventoryStatisticsInterface
    }
    

    method toXmlNode {document} {
        set hashMap [[my jget storeFrontInventoryStatisticsInterface] toHashMap]
        set node [::ModDomHelper::createNameValueNodes $document [[::StoreFrontInventoryStatisticsData::getInstance] jget NAME] $hashMap]
        return $node
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView} ::StoreFrontInventoryStatisticsView {::DomNodeInterface}

namespace eval ::StoreFrontInventoryStatisticsView {
}


