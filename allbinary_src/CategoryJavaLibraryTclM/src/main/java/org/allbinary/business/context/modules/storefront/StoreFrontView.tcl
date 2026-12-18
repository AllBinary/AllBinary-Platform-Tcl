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
# package org.allbinary.business.context.modules.storefront

if {[info object isa class ::StoreFrontView]} {
    oo::define ::StoreFrontView superclass ::JObject
} else {
oo::class create ::StoreFrontView {
    superclass ::JObject
}
}

oo::define ::StoreFrontView {
    method initDefaults_StoreFrontView {} {
        my variable logUtil storeFrontInterface
        set logUtil {}
        set storeFrontInterface {}
    }
    method initFields_StoreFrontView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {storeFrontInterface} {
        my initDefaults_StoreFrontView
        next
        my initFields_StoreFrontView
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [string cat "Constructing: StoreFrontView for: " [$storeFrontInterface getName]] [self] [$commonStrings jget GET_INSTANCE]
        }
        my jset storeFrontInterface $storeFrontInterface
    }
    

    method toXmlNode {document} {
        my variable storeFrontInterface
        set hashMap [$storeFrontInterface toHashMap]
        set storeFrontData [::StoreFrontData::getInstance]
        $hashMap put [$storeFrontData jget CURRENTHOMEHOSTNAME] [$storeFrontInterface getCurrentHomeHostName]
        $hashMap put [$storeFrontData jget CURRENTHOMEHOSTNAMEPATH] [$storeFrontInterface getCurrentHomeHostNamePath]
        $hashMap put [$storeFrontData jget CURRENTHOSTNAME] [$storeFrontInterface getCurrentHostName]
        $hashMap put [$storeFrontData jget CURRENTHOSTNAMEPATH] [$storeFrontInterface getCurrentHostNamePath]
        $hashMap put [::BasketData::staticGet_NAME] [$storeFrontInterface getBasketName]
        set node [::ModDomHelper::createNameValueNodes $document [$storeFrontData jget NAME] $hashMap]
        return $node
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.StoreFrontView} ::StoreFrontView {::DomNodeInterface}

namespace eval ::StoreFrontView {
}


