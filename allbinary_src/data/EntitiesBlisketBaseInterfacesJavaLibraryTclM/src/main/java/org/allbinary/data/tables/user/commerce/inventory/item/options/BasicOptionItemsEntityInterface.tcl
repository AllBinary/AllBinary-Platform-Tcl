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
# package org.allbinary.data.tables.user.commerce.inventory.item.options

if {[info object isa class ::BasicOptionItemsEntityInterface]} {
    oo::define ::BasicOptionItemsEntityInterface superclass ::JObject
} else {
oo::class create ::BasicOptionItemsEntityInterface {
    superclass ::JObject
}
}

oo::define ::BasicOptionItemsEntityInterface {
    method initDefaults_BasicOptionItemsEntityInterface {} {
    }
    method initFields_BasicOptionItemsEntityInterface {} {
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
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityInterface} ::BasicOptionItemsEntityInterface {::BasicDataTableInterface}

namespace eval ::BasicOptionItemsEntityInterface {
}


