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
# package org.allbinary.business.user.commerce.inventory.item.group

if {[info object isa class ::BasicGroupItemData]} {
    oo::define ::BasicGroupItemData superclass ::JObject
} else {
oo::class create ::BasicGroupItemData {
    superclass ::JObject
}
}

oo::define ::BasicGroupItemData {
    method initDefaults_BasicGroupItemData {} {
    }
    method initFields_BasicGroupItemData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData} ::BasicGroupItemData

namespace eval ::BasicGroupItemData {
    variable ITEM_ONEValue {}
    variable ITEM_ONESet 0
    proc staticGet_ITEM_ONE {} {
        variable ITEM_ONEValue
        variable ITEM_ONESet
        if {!$ITEM_ONESet} {
            set ITEM_ONESet 1
            set ITEM_ONEValue "BASICGROUPITEM_ONE"
        }
        return $ITEM_ONEValue
    }
    proc staticSet_ITEM_ONE {value} {
        variable ITEM_ONEValue
        variable ITEM_ONESet
        set ITEM_ONESet 1
        set ITEM_ONEValue $value
    }
    variable ITEM_TWOValue {}
    variable ITEM_TWOSet 0
    proc staticGet_ITEM_TWO {} {
        variable ITEM_TWOValue
        variable ITEM_TWOSet
        if {!$ITEM_TWOSet} {
            set ITEM_TWOSet 1
            set ITEM_TWOValue "BASICGROUPITEM_TWO"
        }
        return $ITEM_TWOValue
    }
    proc staticSet_ITEM_TWO {value} {
        variable ITEM_TWOValue
        variable ITEM_TWOSet
        set ITEM_TWOSet 1
        set ITEM_TWOValue $value
    }
    variable ITEM_THREEValue {}
    variable ITEM_THREESet 0
    proc staticGet_ITEM_THREE {} {
        variable ITEM_THREEValue
        variable ITEM_THREESet
        if {!$ITEM_THREESet} {
            set ITEM_THREESet 1
            set ITEM_THREEValue "BASICGROUPITEM_THREE"
        }
        return $ITEM_THREEValue
    }
    proc staticSet_ITEM_THREE {value} {
        variable ITEM_THREEValue
        variable ITEM_THREESet
        set ITEM_THREESet 1
        set ITEM_THREEValue $value
    }
    variable ITEM_FOURValue {}
    variable ITEM_FOURSet 0
    proc staticGet_ITEM_FOUR {} {
        variable ITEM_FOURValue
        variable ITEM_FOURSet
        if {!$ITEM_FOURSet} {
            set ITEM_FOURSet 1
            set ITEM_FOURValue "BASICGROUPITEM_FOUR"
        }
        return $ITEM_FOURValue
    }
    proc staticSet_ITEM_FOUR {value} {
        variable ITEM_FOURValue
        variable ITEM_FOURSet
        set ITEM_FOURSet 1
        set ITEM_FOURValue $value
    }
    variable ITEM_FIVEValue {}
    variable ITEM_FIVESet 0
    proc staticGet_ITEM_FIVE {} {
        variable ITEM_FIVEValue
        variable ITEM_FIVESet
        if {!$ITEM_FIVESet} {
            set ITEM_FIVESet 1
            set ITEM_FIVEValue "BASICGROUPITEM_FIVE"
        }
        return $ITEM_FIVEValue
    }
    proc staticSet_ITEM_FIVE {value} {
        variable ITEM_FIVEValue
        variable ITEM_FIVESet
        set ITEM_FIVESet 1
        set ITEM_FIVEValue $value
    }
    variable ITEM_SIXValue {}
    variable ITEM_SIXSet 0
    proc staticGet_ITEM_SIX {} {
        variable ITEM_SIXValue
        variable ITEM_SIXSet
        if {!$ITEM_SIXSet} {
            set ITEM_SIXSet 1
            set ITEM_SIXValue "BASICGROUPITEM_SIX"
        }
        return $ITEM_SIXValue
    }
    proc staticSet_ITEM_SIX {value} {
        variable ITEM_SIXValue
        variable ITEM_SIXSet
        set ITEM_SIXSet 1
        set ITEM_SIXValue $value
    }
    variable ITEM_SEVENValue {}
    variable ITEM_SEVENSet 0
    proc staticGet_ITEM_SEVEN {} {
        variable ITEM_SEVENValue
        variable ITEM_SEVENSet
        if {!$ITEM_SEVENSet} {
            set ITEM_SEVENSet 1
            set ITEM_SEVENValue "BASICGROUPITEM_SEVEN"
        }
        return $ITEM_SEVENValue
    }
    proc staticSet_ITEM_SEVEN {value} {
        variable ITEM_SEVENValue
        variable ITEM_SEVENSet
        set ITEM_SEVENSet 1
        set ITEM_SEVENValue $value
    }
    variable ITEM_EIGHTValue {}
    variable ITEM_EIGHTSet 0
    proc staticGet_ITEM_EIGHT {} {
        variable ITEM_EIGHTValue
        variable ITEM_EIGHTSet
        if {!$ITEM_EIGHTSet} {
            set ITEM_EIGHTSet 1
            set ITEM_EIGHTValue "BASICGROUPITEM_EIGHT"
        }
        return $ITEM_EIGHTValue
    }
    proc staticSet_ITEM_EIGHT {value} {
        variable ITEM_EIGHTValue
        variable ITEM_EIGHTSet
        set ITEM_EIGHTSet 1
        set ITEM_EIGHTValue $value
    }
    variable ITEM_NINEValue {}
    variable ITEM_NINESet 0
    proc staticGet_ITEM_NINE {} {
        variable ITEM_NINEValue
        variable ITEM_NINESet
        if {!$ITEM_NINESet} {
            set ITEM_NINESet 1
            set ITEM_NINEValue "BASICGROUPITEM_NINE"
        }
        return $ITEM_NINEValue
    }
    proc staticSet_ITEM_NINE {value} {
        variable ITEM_NINEValue
        variable ITEM_NINESet
        set ITEM_NINESet 1
        set ITEM_NINEValue $value
    }
    variable ITEM_TENValue {}
    variable ITEM_TENSet 0
    proc staticGet_ITEM_TEN {} {
        variable ITEM_TENValue
        variable ITEM_TENSet
        if {!$ITEM_TENSet} {
            set ITEM_TENSet 1
            set ITEM_TENValue "BASICGROUPITEM_TEN"
        }
        return $ITEM_TENValue
    }
    proc staticSet_ITEM_TEN {value} {
        variable ITEM_TENValue
        variable ITEM_TENSet
        set ITEM_TENSet 1
        set ITEM_TENValue $value
    }
}


