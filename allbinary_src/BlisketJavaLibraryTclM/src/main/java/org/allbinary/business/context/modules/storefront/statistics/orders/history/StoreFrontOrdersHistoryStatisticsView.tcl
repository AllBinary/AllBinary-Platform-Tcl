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

if {[info object isa class ::StoreFrontOrdersHistoryStatisticsView]} {
    oo::define ::StoreFrontOrdersHistoryStatisticsView superclass ::JObject
} else {
oo::class create ::StoreFrontOrdersHistoryStatisticsView {
    superclass ::JObject
}
}

oo::define ::StoreFrontOrdersHistoryStatisticsView {
    method initDefaults_StoreFrontOrdersHistoryStatisticsView {} {
        my variable storeFrontOrdersHistoryStatisticsInterface
        set storeFrontOrdersHistoryStatisticsInterface {}
    }
    method initFields_StoreFrontOrdersHistoryStatisticsView {} {
        
        return
    }
    
    constructor {storeFrontOrdersHistoryStatisticsInterface} {
        my initDefaults_StoreFrontOrdersHistoryStatisticsView
        next
        my jset storeFrontOrdersHistoryStatisticsInterface $storeFrontOrdersHistoryStatisticsInterface
    }
    

    method toXmlNode {document} {
        set hashMap [[my jget storeFrontOrdersHistoryStatisticsInterface] toHashMap]
        set node [::ModDomHelper::createNameValueNodes $document [[::StoreFrontOrdersHistoryStatisticsData::getInstance] jget NAME] $hashMap]
        return $node
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsView} ::StoreFrontOrdersHistoryStatisticsView {::DomNodeInterface}

namespace eval ::StoreFrontOrdersHistoryStatisticsView {
}


