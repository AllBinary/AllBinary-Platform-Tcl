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

if {[info object isa class ::ProductListingFactory]} {
    oo::define ::ProductListingFactory superclass ::JObject
} else {
oo::class create ::ProductListingFactory {
    superclass ::JObject
}
}

oo::define ::ProductListingFactory {
    method initDefaults_ProductListingFactory {} {
    }
    method initFields_ProductListingFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {views.admin.inventory.listings.ProductListingFactory} ::ProductListingFactory

namespace eval ::ProductListingFactory {
    proc getInstance {searchRequest} {
        set logUtil [::LogUtil::getInstance]
        try {
            return [::ProductListing new $searchRequest]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget FACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] "ProductListingFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


