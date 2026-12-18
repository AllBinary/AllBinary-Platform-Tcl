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

if {[info object isa class ::InventoryViewSearchInterface]} {
    oo::define ::InventoryViewSearchInterface superclass ::JObject
} else {
oo::class create ::InventoryViewSearchInterface {
    superclass ::JObject
}
}

oo::define ::InventoryViewSearchInterface {
    method initDefaults_InventoryViewSearchInterface {} {
    }
    method initFields_InventoryViewSearchInterface {} {
        return
    }
    

    method searchSingleStaticPage {} {
        ::error [jexception AbstractMethodError searchSingleStaticPage]
    }
    

    method searchSingleDynamicPage {} {
        ::error [jexception AbstractMethodError searchSingleDynamicPage]
    }
    

    method search {} {
        ::error [jexception AbstractMethodError search]
    }
    

    method getProduct {product} {
        ::error [jexception AbstractMethodError getProduct]
    }
}
jregisterclass {views.admin.inventory.listings.InventoryViewSearchInterface} ::InventoryViewSearchInterface

namespace eval ::InventoryViewSearchInterface {
}


