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
# package org.allbinary.business.user.commerce.inventory

if {[info object isa class ::InventoryData]} {
    oo::define ::InventoryData superclass ::JObject
} else {
oo::class create ::InventoryData {
    superclass ::JObject
}
}

oo::define ::InventoryData {
    method initDefaults_InventoryData {} {
    }
    method initFields_InventoryData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.InventoryData} ::InventoryData

namespace eval ::InventoryData {
    variable INVENTORYValue {}
    variable INVENTORYSet 0
    proc staticGet_INVENTORY {} {
        variable INVENTORYValue
        variable INVENTORYSet
        if {!$INVENTORYSet} {
            set INVENTORYSet 1
            set INVENTORYValue "INVENTORY"
        }
        return $INVENTORYValue
    }
    proc staticSet_INVENTORY {value} {
        variable INVENTORYValue
        variable INVENTORYSet
        set INVENTORYSet 1
        set INVENTORYValue $value
    }
}


