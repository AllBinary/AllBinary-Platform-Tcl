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
# package org.allbinary.business.user.commerce.inventory.order

#Retrieves a single order for a user
if {[info object isa class ::OrderHistoryFactory]} {
    oo::define ::OrderHistoryFactory superclass ::JObject
} else {
oo::class create ::OrderHistoryFactory {
    superclass ::JObject
}
}

oo::define ::OrderHistoryFactory {
    method initDefaults_OrderHistoryFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_OrderHistoryFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_OrderHistoryFactory
        next
        my initFields_OrderHistoryFactory
    }
    
}
jregisterclass {org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory} ::OrderHistoryFactory

namespace eval ::OrderHistoryFactory {
    proc getInstance {id} {
        set logUtil [::LogUtil::getInstance]
        try {
            set orderHistoryEntityInterface [::OrderHistoryEntity new]
            return [$orderHistoryEntityInterface getOrder $id]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget FACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] "OrderHistoryFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


