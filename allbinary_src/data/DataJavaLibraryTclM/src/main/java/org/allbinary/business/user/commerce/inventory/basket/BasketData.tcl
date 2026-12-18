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
# package org.allbinary.business.user.commerce.inventory.basket

if {[info object isa class ::BasketData]} {
    oo::define ::BasketData superclass ::JObject
} else {
oo::class create ::BasketData {
    superclass ::JObject
}
}

oo::define ::BasketData {
    method initDefaults_BasketData {} {
    }
    method initFields_BasketData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.basket.BasketData} ::BasketData

namespace eval ::BasketData {
    variable BASKETValue {}
    variable BASKETSet 0
    proc staticGet_BASKET {} {
        variable BASKETValue
        variable BASKETSet
        if {!$BASKETSet} {
            set BASKETSet 1
            set BASKETValue "BASKET"
        }
        return $BASKETValue
    }
    proc staticSet_BASKET {value} {
        variable BASKETValue
        variable BASKETSet
        set BASKETSet 1
        set BASKETValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable BASKETREVIEWValue {}
    variable BASKETREVIEWSet 0
    proc staticGet_BASKETREVIEW {} {
        variable BASKETREVIEWValue
        variable BASKETREVIEWSet
        if {!$BASKETREVIEWSet} {
            set BASKETREVIEWSet 1
            set BASKETREVIEWValue "BASKET_REVIEW"
        }
        return $BASKETREVIEWValue
    }
    proc staticSet_BASKETREVIEW {value} {
        variable BASKETREVIEWValue
        variable BASKETREVIEWSet
        set BASKETREVIEWSet 1
        set BASKETREVIEWValue $value
    }
    variable TOTALWEIGHTValue {}
    variable TOTALWEIGHTSet 0
    proc staticGet_TOTALWEIGHT {} {
        variable TOTALWEIGHTValue
        variable TOTALWEIGHTSet
        if {!$TOTALWEIGHTSet} {
            set TOTALWEIGHTSet 1
            set TOTALWEIGHTValue "BASKET_TOTALWEIGTH"
        }
        return $TOTALWEIGHTValue
    }
    proc staticSet_TOTALWEIGHT {value} {
        variable TOTALWEIGHTValue
        variable TOTALWEIGHTSet
        set TOTALWEIGHTSet 1
        set TOTALWEIGHTValue $value
    }
    variable ITEMTOTALValue {}
    variable ITEMTOTALSet 0
    proc staticGet_ITEMTOTAL {} {
        variable ITEMTOTALValue
        variable ITEMTOTALSet
        if {!$ITEMTOTALSet} {
            set ITEMTOTALSet 1
            set ITEMTOTALValue "BASKET_ITEMTOTAL"
        }
        return $ITEMTOTALValue
    }
    proc staticSet_ITEMTOTAL {value} {
        variable ITEMTOTALValue
        variable ITEMTOTALSet
        set ITEMTOTALSet 1
        set ITEMTOTALValue $value
    }
    variable ITEMTOTALINBASKETValue {}
    variable ITEMTOTALINBASKETSet 0
    proc staticGet_ITEMTOTALINBASKET {} {
        variable ITEMTOTALINBASKETValue
        variable ITEMTOTALINBASKETSet
        if {!$ITEMTOTALINBASKETSet} {
            set ITEMTOTALINBASKETSet 1
            set ITEMTOTALINBASKETValue "BASKET_ITEMTOTALINBASKET"
        }
        return $ITEMTOTALINBASKETValue
    }
    proc staticSet_ITEMTOTALINBASKET {value} {
        variable ITEMTOTALINBASKETValue
        variable ITEMTOTALINBASKETSet
        set ITEMTOTALINBASKETSet 1
        set ITEMTOTALINBASKETValue $value
    }
    variable SUBTOTALValue {}
    variable SUBTOTALSet 0
    proc staticGet_SUBTOTAL {} {
        variable SUBTOTALValue
        variable SUBTOTALSet
        if {!$SUBTOTALSet} {
            set SUBTOTALSet 1
            set SUBTOTALValue "BASKET_SUBTOTAL"
        }
        return $SUBTOTALValue
    }
    proc staticSet_SUBTOTAL {value} {
        variable SUBTOTALValue
        variable SUBTOTALSet
        set SUBTOTALSet 1
        set SUBTOTALValue $value
    }
    variable ISEMPTYValue {}
    variable ISEMPTYSet 0
    proc staticGet_ISEMPTY {} {
        variable ISEMPTYValue
        variable ISEMPTYSet
        if {!$ISEMPTYSet} {
            set ISEMPTYSet 1
            set ISEMPTYValue "BASKET_ISEMPTY"
        }
        return $ISEMPTYValue
    }
    proc staticSet_ISEMPTY {value} {
        variable ISEMPTYValue
        variable ISEMPTYSet
        set ISEMPTYSet 1
        set ISEMPTYValue $value
    }
    variable INSERTValue {}
    variable INSERTSet 0
    proc staticGet_INSERT {} {
        variable INSERTValue
        variable INSERTSet
        if {!$INSERTSet} {
            set INSERTSet 1
            set INSERTValue "BASKET_INSERT"
        }
        return $INSERTValue
    }
    proc staticSet_INSERT {value} {
        variable INSERTValue
        variable INSERTSet
        set INSERTSet 1
        set INSERTValue $value
    }
    variable DELETEValue {}
    variable DELETESet 0
    proc staticGet_DELETE {} {
        variable DELETEValue
        variable DELETESet
        if {!$DELETESet} {
            set DELETESet 1
            set DELETEValue "BASKET_DELETE"
        }
        return $DELETEValue
    }
    proc staticSet_DELETE {value} {
        variable DELETEValue
        variable DELETESet
        set DELETESet 1
        set DELETEValue $value
    }
    variable ADJUSTValue {}
    variable ADJUSTSet 0
    proc staticGet_ADJUST {} {
        variable ADJUSTValue
        variable ADJUSTSet
        if {!$ADJUSTSet} {
            set ADJUSTSet 1
            set ADJUSTValue "BASKET_ADJUST"
        }
        return $ADJUSTValue
    }
    proc staticSet_ADJUST {value} {
        variable ADJUSTValue
        variable ADJUSTSet
        set ADJUSTSet 1
        set ADJUSTValue $value
    }
}


