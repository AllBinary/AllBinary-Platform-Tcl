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
# package org.allbinary.data.tables.user.commerce.inventory.item

if {[info object isa class ::InventoryEntityInterface]} {
    oo::define ::InventoryEntityInterface superclass ::JObject
} else {
oo::class create ::InventoryEntityInterface {
    superclass ::JObject
}
}

oo::define ::InventoryEntityInterface {
    method initDefaults_InventoryEntityInterface {} {
    }
    method initFields_InventoryEntityInterface {} {
        return
    }
    

    method getItem {id} {
        ::error [jexception AbstractMethodError getItem]
    }
    

    method getItems {storeFrontInterface} {
        ::error [jexception AbstractMethodError getItems]
    }
    
    method getWeight {args} {
        if {[llength $args] == 1} {
            lassign $args id
        ::error [jexception AbstractMethodError getWeight]
            return
        }
        return [next {*}$args]
    }
    

    method deleteWhere {key value} {
        ::error [jexception AbstractMethodError deleteWhere]
    }
    

    method insert {values} {
        ::error [jexception AbstractMethodError insert]
    }
    

    method update {updatedValues} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityInterface} ::InventoryEntityInterface {::BasicDataTableInterface}

namespace eval ::InventoryEntityInterface {
}


