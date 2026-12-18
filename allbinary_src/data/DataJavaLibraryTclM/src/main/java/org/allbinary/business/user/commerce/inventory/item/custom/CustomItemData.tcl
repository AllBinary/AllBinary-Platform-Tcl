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
# package org.allbinary.business.user.commerce.inventory.item.custom

if {[info object isa class ::CustomItemData]} {
    oo::define ::CustomItemData superclass ::JObject
} else {
oo::class create ::CustomItemData {
    superclass ::JObject
}
}

oo::define ::CustomItemData {
    method initDefaults_CustomItemData {} {
    }
    method initFields_CustomItemData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.custom.CustomItemData} ::CustomItemData

namespace eval ::CustomItemData {
    variable PACKAGEValue {}
    variable PACKAGESet 0
    proc staticGet_PACKAGE {} {
        variable PACKAGEValue
        variable PACKAGESet
        if {!$PACKAGESet} {
            set PACKAGESet 1
            set PACKAGEValue "CUSTOMITEM_PACKAGE"
        }
        return $PACKAGEValue
    }
    proc staticSet_PACKAGE {value} {
        variable PACKAGEValue
        variable PACKAGESet
        set PACKAGESet 1
        set PACKAGEValue $value
    }
}


