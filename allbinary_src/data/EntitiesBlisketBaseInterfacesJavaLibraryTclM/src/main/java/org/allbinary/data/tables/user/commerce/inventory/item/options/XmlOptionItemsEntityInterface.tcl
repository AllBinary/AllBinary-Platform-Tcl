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

if {[info object isa class ::XmlOptionItemsEntityInterface]} {
    oo::define ::XmlOptionItemsEntityInterface superclass ::JObject
} else {
oo::class create ::XmlOptionItemsEntityInterface {
    superclass ::JObject
}
}

oo::define ::XmlOptionItemsEntityInterface {
    method initDefaults_XmlOptionItemsEntityInterface {} {
    }
    method initFields_XmlOptionItemsEntityInterface {} {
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
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.item.options.XmlOptionItemsEntityInterface} ::XmlOptionItemsEntityInterface {::BasicDataTableInterface}

namespace eval ::XmlOptionItemsEntityInterface {
}


