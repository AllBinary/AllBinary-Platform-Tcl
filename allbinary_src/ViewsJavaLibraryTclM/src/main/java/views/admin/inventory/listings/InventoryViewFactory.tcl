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
# package views.admin.inventory.listings

if {[info object isa class ::InventoryViewFactory]} {
    oo::define ::InventoryViewFactory superclass ::JObject
} else {
oo::class create ::InventoryViewFactory {
    superclass ::JObject
}
}

oo::define ::InventoryViewFactory {
    method initDefaults_InventoryViewFactory {} {
    }
    method initFields_InventoryViewFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {views.admin.inventory.listings.InventoryViewFactory} ::InventoryViewFactory

namespace eval ::InventoryViewFactory {
    proc getInstance {searchRequest} {
        set logUtil [::LogUtil::getInstance]
        try {
            return [::InventorySearch new $searchRequest]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] "InventoryViewFactory" "getInstance(SearchRequest)" $e
            }
            return {}
        }
    }
}


