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

if {[info object isa class ::StoreFrontFactory]} {
    oo::define ::StoreFrontFactory superclass ::JObject
} else {
oo::class create ::StoreFrontFactory {
    superclass ::JObject
}
}

oo::define ::StoreFrontFactory {
    method initDefaults_StoreFrontFactory {} {
    }
    method initFields_StoreFrontFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.business.context.modules.storefront.StoreFrontFactory} ::StoreFrontFactory

namespace eval ::StoreFrontFactory {
    proc getInstance {storeName} {
        set logUtil [::LogUtil::getInstance]
        try {
            set storeFronts [[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance]
            return [$storeFronts getStoreFrontInterface $storeName]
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


