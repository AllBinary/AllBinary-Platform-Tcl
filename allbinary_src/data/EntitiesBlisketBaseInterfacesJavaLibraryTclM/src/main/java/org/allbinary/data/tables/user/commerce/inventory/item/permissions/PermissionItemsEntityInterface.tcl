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
# package org.allbinary.data.tables.user.commerce.inventory.item.permissions

if {[info object isa class ::PermissionItemsEntityInterface]} {
    oo::define ::PermissionItemsEntityInterface superclass ::JObject
} else {
oo::class create ::PermissionItemsEntityInterface {
    superclass ::JObject
}
}

oo::define ::PermissionItemsEntityInterface {
    method initDefaults_PermissionItemsEntityInterface {} {
    }
    method initFields_PermissionItemsEntityInterface {} {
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
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityInterface} ::PermissionItemsEntityInterface {::BasicDataTableInterface}

namespace eval ::PermissionItemsEntityInterface {
}


