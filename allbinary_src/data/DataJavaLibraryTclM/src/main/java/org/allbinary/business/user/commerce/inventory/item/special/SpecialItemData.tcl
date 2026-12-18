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
# package org.allbinary.business.user.commerce.inventory.item.special

if {[info object isa class ::SpecialItemData]} {
    oo::define ::SpecialItemData superclass ::JObject
} else {
oo::class create ::SpecialItemData {
    superclass ::JObject
}
}

oo::define ::SpecialItemData {
    method initDefaults_SpecialItemData {} {
    }
    method initFields_SpecialItemData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.special.SpecialItemData} ::SpecialItemData

namespace eval ::SpecialItemData {
    variable START_TIMEValue {}
    variable START_TIMESet 0
    proc staticGet_START_TIME {} {
        variable START_TIMEValue
        variable START_TIMESet
        if {!$START_TIMESet} {
            set START_TIMESet 1
            set START_TIMEValue "SPECIALITEM_START_TIME"
        }
        return $START_TIMEValue
    }
    proc staticSet_START_TIME {value} {
        variable START_TIMEValue
        variable START_TIMESet
        set START_TIMESet 1
        set START_TIMEValue $value
    }
    variable END_TIMEValue {}
    variable END_TIMESet 0
    proc staticGet_END_TIME {} {
        variable END_TIMEValue
        variable END_TIMESet
        if {!$END_TIMESet} {
            set END_TIMESet 1
            set END_TIMEValue "SPECIALITEM_END_TIME"
        }
        return $END_TIMEValue
    }
    proc staticSet_END_TIME {value} {
        variable END_TIMEValue
        variable END_TIMESet
        set END_TIMESet 1
        set END_TIMEValue $value
    }
}


