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

if {[info object isa class ::OrderItemsEntityFactory]} {
    oo::define ::OrderItemsEntityFactory superclass ::JObject
} else {
oo::class create ::OrderItemsEntityFactory {
    superclass ::JObject
}
}

oo::define ::OrderItemsEntityFactory {
    method initDefaults_OrderItemsEntityFactory {} {
    }
    method initFields_OrderItemsEntityFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory} ::OrderItemsEntityFactory

namespace eval ::OrderItemsEntityFactory {
    proc getInstance {} {
        set logUtil [::LogUtil::getInstance]
        try {
            return [::OrderItemsEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] "OrderItemsEntityFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


