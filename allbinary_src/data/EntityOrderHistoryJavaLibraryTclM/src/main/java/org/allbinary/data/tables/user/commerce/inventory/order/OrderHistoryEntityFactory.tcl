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
# package org.allbinary.data.tables.user.commerce.inventory.order

if {[info object isa class ::OrderHistoryEntityFactory]} {
    oo::define ::OrderHistoryEntityFactory superclass ::JObject
} else {
oo::class create ::OrderHistoryEntityFactory {
    superclass ::JObject
}
}

oo::define ::OrderHistoryEntityFactory {
    method initDefaults_OrderHistoryEntityFactory {} {
    }
    method initFields_OrderHistoryEntityFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory} ::OrderHistoryEntityFactory

namespace eval ::OrderHistoryEntityFactory {
    proc getInstance {} {
        set logUtil [::LogUtil::getInstance]
        try {
            return [::OrderHistoryEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] "OrderHistoryEntityFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


