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
# package org.allbinary.business.context.modules.storefront.statistics.users

if {[info object isa class ::StoreFrontUsersStatisticsView]} {
    oo::define ::StoreFrontUsersStatisticsView superclass ::JObject
} else {
oo::class create ::StoreFrontUsersStatisticsView {
    superclass ::JObject
}
}

oo::define ::StoreFrontUsersStatisticsView {
    method initDefaults_StoreFrontUsersStatisticsView {} {
        my variable storeFrontUsersStatisticsInterface
        set storeFrontUsersStatisticsInterface {}
    }
    method initFields_StoreFrontUsersStatisticsView {} {
        
        return
    }
    
    constructor {storeFrontUsersStatisticsInterface} {
        my initDefaults_StoreFrontUsersStatisticsView
        next
        my jset storeFrontUsersStatisticsInterface $storeFrontUsersStatisticsInterface
    }
    

    method toXmlNode {document} {
        set hashMap [[my jget storeFrontUsersStatisticsInterface] toHashMap]
        set node [::ModDomHelper::createNameValueNodes $document [[::StoreFrontUsersStatisticsData::getInstance] jget NAME] $hashMap]
        return $node
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsView} ::StoreFrontUsersStatisticsView {::DomNodeInterface}

namespace eval ::StoreFrontUsersStatisticsView {
}


