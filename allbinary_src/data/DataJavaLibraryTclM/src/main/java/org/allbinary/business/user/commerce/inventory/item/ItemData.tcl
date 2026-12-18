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
# package org.allbinary.business.user.commerce.inventory.item

if {[info object isa class ::ItemData]} {
    oo::define ::ItemData superclass ::JObject
} else {
oo::class create ::ItemData {
    superclass ::JObject
}
}

oo::define ::ItemData {
    method initDefaults_ItemData {} {
    }
    method initFields_ItemData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.ItemData} ::ItemData

namespace eval ::ItemData {
    variable ITEMValue {}
    variable ITEMSet 0
    proc staticGet_ITEM {} {
        variable ITEMValue
        variable ITEMSet
        if {!$ITEMSet} {
            set ITEMSet 1
            set ITEMValue "ITEM"
        }
        return $ITEMValue
    }
    proc staticSet_ITEM {value} {
        variable ITEMValue
        variable ITEMSet
        set ITEMSet 1
        set ITEMValue $value
    }
}


