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
# package org.allbinary.data.tables.user.commerce.inventory.item.customs

if {[info object isa class ::CustomItemsEntityInterface]} {
    oo::define ::CustomItemsEntityInterface superclass ::JObject
} else {
oo::class create ::CustomItemsEntityInterface {
    superclass ::JObject
}
}

oo::define ::CustomItemsEntityInterface {
    method initDefaults_CustomItemsEntityInterface {} {
    }
    method initFields_CustomItemsEntityInterface {} {
        return
    }
    

    method delete {value} {
        ::error [jexception AbstractMethodError delete]
    }
    

    method insert {values} {
        ::error [jexception AbstractMethodError insert]
    }
    

    method update {updatedValues} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.item.customs.CustomItemsEntityInterface} ::CustomItemsEntityInterface {::BasicDataTableInterface}

namespace eval ::CustomItemsEntityInterface {
}


