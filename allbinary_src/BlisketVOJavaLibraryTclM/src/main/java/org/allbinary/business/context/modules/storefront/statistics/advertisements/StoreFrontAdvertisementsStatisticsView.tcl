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

if {[info object isa class ::StoreFrontAdvertisementsStatisticsView]} {
    oo::define ::StoreFrontAdvertisementsStatisticsView superclass ::JObject
} else {
oo::class create ::StoreFrontAdvertisementsStatisticsView {
    superclass ::JObject
}
}

oo::define ::StoreFrontAdvertisementsStatisticsView {
    method initDefaults_StoreFrontAdvertisementsStatisticsView {} {
        my variable storeFrontAdvertisementsStatisticsInterface
        set storeFrontAdvertisementsStatisticsInterface {}
    }
    method initFields_StoreFrontAdvertisementsStatisticsView {} {
        
        return
    }
    
    constructor {storeFrontAdvertisementsStatisticsInterface} {
        my initDefaults_StoreFrontAdvertisementsStatisticsView
        next
        my jset storeFrontAdvertisementsStatisticsInterface $storeFrontAdvertisementsStatisticsInterface
    }
    

    method toXmlNode {document} {
        set hashMap [[my jget storeFrontAdvertisementsStatisticsInterface] toHashMap]
        set node [::ModDomHelper::createNameValueNodes $document [[::StoreFrontAdvertisementsStatisticsData::getInstance] jget NAME] $hashMap]
        return $node
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsView} ::StoreFrontAdvertisementsStatisticsView {::DomNodeInterface}

namespace eval ::StoreFrontAdvertisementsStatisticsView {
}


