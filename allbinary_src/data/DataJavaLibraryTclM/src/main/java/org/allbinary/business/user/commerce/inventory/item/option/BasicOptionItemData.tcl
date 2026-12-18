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
# package org.allbinary.business.user.commerce.inventory.item.option

if {[info object isa class ::BasicOptionItemData]} {
    oo::define ::BasicOptionItemData superclass ::JObject
} else {
oo::class create ::BasicOptionItemData {
    superclass ::JObject
}
}

oo::define ::BasicOptionItemData {
    method initDefaults_BasicOptionItemData {} {
    }
    method initFields_BasicOptionItemData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData} ::BasicOptionItemData

namespace eval ::BasicOptionItemData {
    variable OPTION_ONE_TITLEValue {}
    variable OPTION_ONE_TITLESet 0
    proc staticGet_OPTION_ONE_TITLE {} {
        variable OPTION_ONE_TITLEValue
        variable OPTION_ONE_TITLESet
        if {!$OPTION_ONE_TITLESet} {
            set OPTION_ONE_TITLESet 1
            set OPTION_ONE_TITLEValue "BASICOPTIONITEM_OPTION_ONE_TITLE"
        }
        return $OPTION_ONE_TITLEValue
    }
    proc staticSet_OPTION_ONE_TITLE {value} {
        variable OPTION_ONE_TITLEValue
        variable OPTION_ONE_TITLESet
        set OPTION_ONE_TITLESet 1
        set OPTION_ONE_TITLEValue $value
    }
    variable DEFAULT_OPTION_ITEMValue {}
    variable DEFAULT_OPTION_ITEMSet 0
    proc staticGet_DEFAULT_OPTION_ITEM {} {
        variable DEFAULT_OPTION_ITEMValue
        variable DEFAULT_OPTION_ITEMSet
        if {!$DEFAULT_OPTION_ITEMSet} {
            set DEFAULT_OPTION_ITEMSet 1
            set DEFAULT_OPTION_ITEMValue "BASICOPTIONITEM_DEFAULT_OPTION_ITEM"
        }
        return $DEFAULT_OPTION_ITEMValue
    }
    proc staticSet_DEFAULT_OPTION_ITEM {value} {
        variable DEFAULT_OPTION_ITEMValue
        variable DEFAULT_OPTION_ITEMSet
        set DEFAULT_OPTION_ITEMSet 1
        set DEFAULT_OPTION_ITEMValue $value
    }
    variable DEFAULT_OPTION_VALUEValue {}
    variable DEFAULT_OPTION_VALUESet 0
    proc staticGet_DEFAULT_OPTION_VALUE {} {
        variable DEFAULT_OPTION_VALUEValue
        variable DEFAULT_OPTION_VALUESet
        if {!$DEFAULT_OPTION_VALUESet} {
            set DEFAULT_OPTION_VALUESet 1
            set DEFAULT_OPTION_VALUEValue "BASICOPTIONITEM_DEFAULT_OPTION_VALUE"
        }
        return $DEFAULT_OPTION_VALUEValue
    }
    proc staticSet_DEFAULT_OPTION_VALUE {value} {
        variable DEFAULT_OPTION_VALUEValue
        variable DEFAULT_OPTION_VALUESet
        set DEFAULT_OPTION_VALUESet 1
        set DEFAULT_OPTION_VALUEValue $value
    }
    variable OPTION_ONE_ONE_ITEMValue {}
    variable OPTION_ONE_ONE_ITEMSet 0
    proc staticGet_OPTION_ONE_ONE_ITEM {} {
        variable OPTION_ONE_ONE_ITEMValue
        variable OPTION_ONE_ONE_ITEMSet
        if {!$OPTION_ONE_ONE_ITEMSet} {
            set OPTION_ONE_ONE_ITEMSet 1
            set OPTION_ONE_ONE_ITEMValue "BASICOPTIONITEM_OPTION_ONE_ONE_ITEM"
        }
        return $OPTION_ONE_ONE_ITEMValue
    }
    proc staticSet_OPTION_ONE_ONE_ITEM {value} {
        variable OPTION_ONE_ONE_ITEMValue
        variable OPTION_ONE_ONE_ITEMSet
        set OPTION_ONE_ONE_ITEMSet 1
        set OPTION_ONE_ONE_ITEMValue $value
    }
    variable OPTION_ONE_ONE_VALUEValue {}
    variable OPTION_ONE_ONE_VALUESet 0
    proc staticGet_OPTION_ONE_ONE_VALUE {} {
        variable OPTION_ONE_ONE_VALUEValue
        variable OPTION_ONE_ONE_VALUESet
        if {!$OPTION_ONE_ONE_VALUESet} {
            set OPTION_ONE_ONE_VALUESet 1
            set OPTION_ONE_ONE_VALUEValue "BASICOPTIONITEM_OPTION_ONE_ONE_VALUE"
        }
        return $OPTION_ONE_ONE_VALUEValue
    }
    proc staticSet_OPTION_ONE_ONE_VALUE {value} {
        variable OPTION_ONE_ONE_VALUEValue
        variable OPTION_ONE_ONE_VALUESet
        set OPTION_ONE_ONE_VALUESet 1
        set OPTION_ONE_ONE_VALUEValue $value
    }
    variable OPTION_ONE_TWO_ITEMValue {}
    variable OPTION_ONE_TWO_ITEMSet 0
    proc staticGet_OPTION_ONE_TWO_ITEM {} {
        variable OPTION_ONE_TWO_ITEMValue
        variable OPTION_ONE_TWO_ITEMSet
        if {!$OPTION_ONE_TWO_ITEMSet} {
            set OPTION_ONE_TWO_ITEMSet 1
            set OPTION_ONE_TWO_ITEMValue "BASICOPTIONITEM_OPTION_ONE_TWO_ITEM"
        }
        return $OPTION_ONE_TWO_ITEMValue
    }
    proc staticSet_OPTION_ONE_TWO_ITEM {value} {
        variable OPTION_ONE_TWO_ITEMValue
        variable OPTION_ONE_TWO_ITEMSet
        set OPTION_ONE_TWO_ITEMSet 1
        set OPTION_ONE_TWO_ITEMValue $value
    }
    variable OPTION_ONE_TWO_VALUEValue {}
    variable OPTION_ONE_TWO_VALUESet 0
    proc staticGet_OPTION_ONE_TWO_VALUE {} {
        variable OPTION_ONE_TWO_VALUEValue
        variable OPTION_ONE_TWO_VALUESet
        if {!$OPTION_ONE_TWO_VALUESet} {
            set OPTION_ONE_TWO_VALUESet 1
            set OPTION_ONE_TWO_VALUEValue "BASICOPTIONITEM_OPTION_ONE_TWO_VALUE"
        }
        return $OPTION_ONE_TWO_VALUEValue
    }
    proc staticSet_OPTION_ONE_TWO_VALUE {value} {
        variable OPTION_ONE_TWO_VALUEValue
        variable OPTION_ONE_TWO_VALUESet
        set OPTION_ONE_TWO_VALUESet 1
        set OPTION_ONE_TWO_VALUEValue $value
    }
    variable OPTION_ONE_THREE_ITEMValue {}
    variable OPTION_ONE_THREE_ITEMSet 0
    proc staticGet_OPTION_ONE_THREE_ITEM {} {
        variable OPTION_ONE_THREE_ITEMValue
        variable OPTION_ONE_THREE_ITEMSet
        if {!$OPTION_ONE_THREE_ITEMSet} {
            set OPTION_ONE_THREE_ITEMSet 1
            set OPTION_ONE_THREE_ITEMValue "BASICOPTIONITEM_OPTION_ONE_THREE_ITEM"
        }
        return $OPTION_ONE_THREE_ITEMValue
    }
    proc staticSet_OPTION_ONE_THREE_ITEM {value} {
        variable OPTION_ONE_THREE_ITEMValue
        variable OPTION_ONE_THREE_ITEMSet
        set OPTION_ONE_THREE_ITEMSet 1
        set OPTION_ONE_THREE_ITEMValue $value
    }
    variable OPTION_ONE_THREE_VALUEValue {}
    variable OPTION_ONE_THREE_VALUESet 0
    proc staticGet_OPTION_ONE_THREE_VALUE {} {
        variable OPTION_ONE_THREE_VALUEValue
        variable OPTION_ONE_THREE_VALUESet
        if {!$OPTION_ONE_THREE_VALUESet} {
            set OPTION_ONE_THREE_VALUESet 1
            set OPTION_ONE_THREE_VALUEValue "BASICOPTIONITEM_OPTION_ONE_THREE_VALUE"
        }
        return $OPTION_ONE_THREE_VALUEValue
    }
    proc staticSet_OPTION_ONE_THREE_VALUE {value} {
        variable OPTION_ONE_THREE_VALUEValue
        variable OPTION_ONE_THREE_VALUESet
        set OPTION_ONE_THREE_VALUESet 1
        set OPTION_ONE_THREE_VALUEValue $value
    }
    variable OPTION_ONE_FOUR_ITEMValue {}
    variable OPTION_ONE_FOUR_ITEMSet 0
    proc staticGet_OPTION_ONE_FOUR_ITEM {} {
        variable OPTION_ONE_FOUR_ITEMValue
        variable OPTION_ONE_FOUR_ITEMSet
        if {!$OPTION_ONE_FOUR_ITEMSet} {
            set OPTION_ONE_FOUR_ITEMSet 1
            set OPTION_ONE_FOUR_ITEMValue "BASICOPTIONITEM_OPTION_ONE_FOUR_ITEM"
        }
        return $OPTION_ONE_FOUR_ITEMValue
    }
    proc staticSet_OPTION_ONE_FOUR_ITEM {value} {
        variable OPTION_ONE_FOUR_ITEMValue
        variable OPTION_ONE_FOUR_ITEMSet
        set OPTION_ONE_FOUR_ITEMSet 1
        set OPTION_ONE_FOUR_ITEMValue $value
    }
    variable OPTION_ONE_FOUR_VALUEValue {}
    variable OPTION_ONE_FOUR_VALUESet 0
    proc staticGet_OPTION_ONE_FOUR_VALUE {} {
        variable OPTION_ONE_FOUR_VALUEValue
        variable OPTION_ONE_FOUR_VALUESet
        if {!$OPTION_ONE_FOUR_VALUESet} {
            set OPTION_ONE_FOUR_VALUESet 1
            set OPTION_ONE_FOUR_VALUEValue "BASICOPTIONITEM_OPTION_ONE_FOUR_VALUE"
        }
        return $OPTION_ONE_FOUR_VALUEValue
    }
    proc staticSet_OPTION_ONE_FOUR_VALUE {value} {
        variable OPTION_ONE_FOUR_VALUEValue
        variable OPTION_ONE_FOUR_VALUESet
        set OPTION_ONE_FOUR_VALUESet 1
        set OPTION_ONE_FOUR_VALUEValue $value
    }
    variable OPTION_ONE_FIVE_ITEMValue {}
    variable OPTION_ONE_FIVE_ITEMSet 0
    proc staticGet_OPTION_ONE_FIVE_ITEM {} {
        variable OPTION_ONE_FIVE_ITEMValue
        variable OPTION_ONE_FIVE_ITEMSet
        if {!$OPTION_ONE_FIVE_ITEMSet} {
            set OPTION_ONE_FIVE_ITEMSet 1
            set OPTION_ONE_FIVE_ITEMValue "BASICOPTIONITEM_OPTION_ONE_FIVE_ITEM"
        }
        return $OPTION_ONE_FIVE_ITEMValue
    }
    proc staticSet_OPTION_ONE_FIVE_ITEM {value} {
        variable OPTION_ONE_FIVE_ITEMValue
        variable OPTION_ONE_FIVE_ITEMSet
        set OPTION_ONE_FIVE_ITEMSet 1
        set OPTION_ONE_FIVE_ITEMValue $value
    }
    variable OPTION_ONE_FIVE_VALUEValue {}
    variable OPTION_ONE_FIVE_VALUESet 0
    proc staticGet_OPTION_ONE_FIVE_VALUE {} {
        variable OPTION_ONE_FIVE_VALUEValue
        variable OPTION_ONE_FIVE_VALUESet
        if {!$OPTION_ONE_FIVE_VALUESet} {
            set OPTION_ONE_FIVE_VALUESet 1
            set OPTION_ONE_FIVE_VALUEValue "BASICOPTIONITEM_OPTION_ONE_FIVE_VALUE"
        }
        return $OPTION_ONE_FIVE_VALUEValue
    }
    proc staticSet_OPTION_ONE_FIVE_VALUE {value} {
        variable OPTION_ONE_FIVE_VALUEValue
        variable OPTION_ONE_FIVE_VALUESet
        set OPTION_ONE_FIVE_VALUESet 1
        set OPTION_ONE_FIVE_VALUEValue $value
    }
    variable OPTION_ONE_SIX_ITEMValue {}
    variable OPTION_ONE_SIX_ITEMSet 0
    proc staticGet_OPTION_ONE_SIX_ITEM {} {
        variable OPTION_ONE_SIX_ITEMValue
        variable OPTION_ONE_SIX_ITEMSet
        if {!$OPTION_ONE_SIX_ITEMSet} {
            set OPTION_ONE_SIX_ITEMSet 1
            set OPTION_ONE_SIX_ITEMValue "BASICOPTIONITEM_OPTION_ONE_SIX_ITEM"
        }
        return $OPTION_ONE_SIX_ITEMValue
    }
    proc staticSet_OPTION_ONE_SIX_ITEM {value} {
        variable OPTION_ONE_SIX_ITEMValue
        variable OPTION_ONE_SIX_ITEMSet
        set OPTION_ONE_SIX_ITEMSet 1
        set OPTION_ONE_SIX_ITEMValue $value
    }
    variable OPTION_ONE_SIX_VALUEValue {}
    variable OPTION_ONE_SIX_VALUESet 0
    proc staticGet_OPTION_ONE_SIX_VALUE {} {
        variable OPTION_ONE_SIX_VALUEValue
        variable OPTION_ONE_SIX_VALUESet
        if {!$OPTION_ONE_SIX_VALUESet} {
            set OPTION_ONE_SIX_VALUESet 1
            set OPTION_ONE_SIX_VALUEValue "BASICOPTIONITEM_OPTION_ONE_SIX_VALUE"
        }
        return $OPTION_ONE_SIX_VALUEValue
    }
    proc staticSet_OPTION_ONE_SIX_VALUE {value} {
        variable OPTION_ONE_SIX_VALUEValue
        variable OPTION_ONE_SIX_VALUESet
        set OPTION_ONE_SIX_VALUESet 1
        set OPTION_ONE_SIX_VALUEValue $value
    }
    variable OPTION_ONE_SEVEN_ITEMValue {}
    variable OPTION_ONE_SEVEN_ITEMSet 0
    proc staticGet_OPTION_ONE_SEVEN_ITEM {} {
        variable OPTION_ONE_SEVEN_ITEMValue
        variable OPTION_ONE_SEVEN_ITEMSet
        if {!$OPTION_ONE_SEVEN_ITEMSet} {
            set OPTION_ONE_SEVEN_ITEMSet 1
            set OPTION_ONE_SEVEN_ITEMValue "BASICOPTIONITEM_OPTION_ONE_SEVEN_ITEM"
        }
        return $OPTION_ONE_SEVEN_ITEMValue
    }
    proc staticSet_OPTION_ONE_SEVEN_ITEM {value} {
        variable OPTION_ONE_SEVEN_ITEMValue
        variable OPTION_ONE_SEVEN_ITEMSet
        set OPTION_ONE_SEVEN_ITEMSet 1
        set OPTION_ONE_SEVEN_ITEMValue $value
    }
    variable OPTION_ONE_SEVEN_VALUEValue {}
    variable OPTION_ONE_SEVEN_VALUESet 0
    proc staticGet_OPTION_ONE_SEVEN_VALUE {} {
        variable OPTION_ONE_SEVEN_VALUEValue
        variable OPTION_ONE_SEVEN_VALUESet
        if {!$OPTION_ONE_SEVEN_VALUESet} {
            set OPTION_ONE_SEVEN_VALUESet 1
            set OPTION_ONE_SEVEN_VALUEValue "BASICOPTIONITEM_OPTION_ONE_SEVEN_VALUE"
        }
        return $OPTION_ONE_SEVEN_VALUEValue
    }
    proc staticSet_OPTION_ONE_SEVEN_VALUE {value} {
        variable OPTION_ONE_SEVEN_VALUEValue
        variable OPTION_ONE_SEVEN_VALUESet
        set OPTION_ONE_SEVEN_VALUESet 1
        set OPTION_ONE_SEVEN_VALUEValue $value
    }
    variable OPTION_ONE_EIGHT_ITEMValue {}
    variable OPTION_ONE_EIGHT_ITEMSet 0
    proc staticGet_OPTION_ONE_EIGHT_ITEM {} {
        variable OPTION_ONE_EIGHT_ITEMValue
        variable OPTION_ONE_EIGHT_ITEMSet
        if {!$OPTION_ONE_EIGHT_ITEMSet} {
            set OPTION_ONE_EIGHT_ITEMSet 1
            set OPTION_ONE_EIGHT_ITEMValue "BASICOPTIONITEM_OPTION_ONE_EIGHT_ITEM"
        }
        return $OPTION_ONE_EIGHT_ITEMValue
    }
    proc staticSet_OPTION_ONE_EIGHT_ITEM {value} {
        variable OPTION_ONE_EIGHT_ITEMValue
        variable OPTION_ONE_EIGHT_ITEMSet
        set OPTION_ONE_EIGHT_ITEMSet 1
        set OPTION_ONE_EIGHT_ITEMValue $value
    }
    variable OPTION_ONE_EIGHT_VALUEValue {}
    variable OPTION_ONE_EIGHT_VALUESet 0
    proc staticGet_OPTION_ONE_EIGHT_VALUE {} {
        variable OPTION_ONE_EIGHT_VALUEValue
        variable OPTION_ONE_EIGHT_VALUESet
        if {!$OPTION_ONE_EIGHT_VALUESet} {
            set OPTION_ONE_EIGHT_VALUESet 1
            set OPTION_ONE_EIGHT_VALUEValue "BASICOPTIONITEM_OPTION_ONE_EIGHT_VALUE"
        }
        return $OPTION_ONE_EIGHT_VALUEValue
    }
    proc staticSet_OPTION_ONE_EIGHT_VALUE {value} {
        variable OPTION_ONE_EIGHT_VALUEValue
        variable OPTION_ONE_EIGHT_VALUESet
        set OPTION_ONE_EIGHT_VALUESet 1
        set OPTION_ONE_EIGHT_VALUEValue $value
    }
    variable OPTION_ONE_NINE_ITEMValue {}
    variable OPTION_ONE_NINE_ITEMSet 0
    proc staticGet_OPTION_ONE_NINE_ITEM {} {
        variable OPTION_ONE_NINE_ITEMValue
        variable OPTION_ONE_NINE_ITEMSet
        if {!$OPTION_ONE_NINE_ITEMSet} {
            set OPTION_ONE_NINE_ITEMSet 1
            set OPTION_ONE_NINE_ITEMValue "BASICOPTIONITEM_OPTION_ONE_NINE_ITEM"
        }
        return $OPTION_ONE_NINE_ITEMValue
    }
    proc staticSet_OPTION_ONE_NINE_ITEM {value} {
        variable OPTION_ONE_NINE_ITEMValue
        variable OPTION_ONE_NINE_ITEMSet
        set OPTION_ONE_NINE_ITEMSet 1
        set OPTION_ONE_NINE_ITEMValue $value
    }
    variable OPTION_ONE_NINE_VALUEValue {}
    variable OPTION_ONE_NINE_VALUESet 0
    proc staticGet_OPTION_ONE_NINE_VALUE {} {
        variable OPTION_ONE_NINE_VALUEValue
        variable OPTION_ONE_NINE_VALUESet
        if {!$OPTION_ONE_NINE_VALUESet} {
            set OPTION_ONE_NINE_VALUESet 1
            set OPTION_ONE_NINE_VALUEValue "BASICOPTIONITEM_OPTION_ONE_NINE_VALUE"
        }
        return $OPTION_ONE_NINE_VALUEValue
    }
    proc staticSet_OPTION_ONE_NINE_VALUE {value} {
        variable OPTION_ONE_NINE_VALUEValue
        variable OPTION_ONE_NINE_VALUESet
        set OPTION_ONE_NINE_VALUESet 1
        set OPTION_ONE_NINE_VALUEValue $value
    }
}


