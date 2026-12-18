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

if {[info object isa class ::StoreFrontViewFactory]} {
    oo::define ::StoreFrontViewFactory superclass ::JObject
} else {
oo::class create ::StoreFrontViewFactory {
    superclass ::JObject
}
}

oo::define ::StoreFrontViewFactory {
    method initDefaults_StoreFrontViewFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_StoreFrontViewFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_StoreFrontViewFactory
        next
        my initFields_StoreFrontViewFactory
    }
    
}
jregisterclass {org.allbinary.business.context.modules.storefront.StoreFrontViewFactory} ::StoreFrontViewFactory

namespace eval ::StoreFrontViewFactory {
    proc getInstance {storeName} {
        set logUtil [::LogUtil::getInstance]
        try {
            set storeFronts [[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance]
            return [::StoreFrontView new [$storeFronts getStoreFrontInterface $storeName]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget FACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] "StoreFrontFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


