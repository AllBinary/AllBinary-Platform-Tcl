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

if {[info object isa class ::RealTimeStoreFrontStatisticsView]} {
    oo::define ::RealTimeStoreFrontStatisticsView superclass ::JObject
} else {
oo::class create ::RealTimeStoreFrontStatisticsView {
    superclass ::JObject
}
}

oo::define ::RealTimeStoreFrontStatisticsView {
    method initDefaults_RealTimeStoreFrontStatisticsView {} {
        my variable storeFrontStatisticsInterface userRole
        set storeFrontStatisticsInterface {}
        set userRole {}
    }
    method initFields_RealTimeStoreFrontStatisticsView {} {
        
        
        return
    }
    
    constructor {storeFrontStatisticsInterface userRole} {
        my initDefaults_RealTimeStoreFrontStatisticsView
        next
        my jset storeFrontStatisticsInterface $storeFrontStatisticsInterface
        my jset userRole $userRole
    }
    

    method toXmlNode {document} {
        my variable storeFrontStatisticsInterface
        set node [$document createElement [[::StoreFrontStatisticsData::getInstance] jget NAME]]
        set storeFrontAdvertisementsStatisticsInterface [$storeFrontStatisticsInterface getAdvertisements]
        set storeFrontAdvertisementsStatisticsDomNodeInterface [::StoreFrontAdvertisementsStatisticsView new $storeFrontAdvertisementsStatisticsInterface]
        $node appendChild [$storeFrontAdvertisementsStatisticsDomNodeInterface toXmlNode $document]
        set storeFrontInventoryStatisticsInterface [$storeFrontStatisticsInterface getInventory]
        set storeFrontInventoryStatisticsDomNodeInterface [::StoreFrontInventoryStatisticsView new $storeFrontInventoryStatisticsInterface]
        $node appendChild [$storeFrontInventoryStatisticsDomNodeInterface toXmlNode $document]
        set storeFrontOrdersHistoryStatisticsInterface [$storeFrontStatisticsInterface getOrders]
        set storeFrontOrdersHistoryStatisticsDomNodeInterface [::StoreFrontOrdersHistoryStatisticsView new $storeFrontOrdersHistoryStatisticsInterface]
        $node appendChild [$storeFrontOrdersHistoryStatisticsDomNodeInterface toXmlNode $document]
        if {[expr {[my jget userRole] eq [[::UserRoleFactory::getInstance] jget ADMINISTRATOR]}]} {
            set storeFrontUsersStatisticsInterface [$storeFrontStatisticsInterface getUsers]
            set storeFrontUsersStatisticsDomNodeInterface [::StoreFrontUsersStatisticsView new $storeFrontUsersStatisticsInterface]
            $node appendChild [$storeFrontUsersStatisticsDomNodeInterface toXmlNode $document]
        }
        return $node
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView} ::RealTimeStoreFrontStatisticsView {::DomNodeInterface}

namespace eval ::RealTimeStoreFrontStatisticsView {
}


