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
# package org.allbinary.business.user.commerce.shipping

if {[info object isa class ::ShippingMethodsData]} {
    oo::define ::ShippingMethodsData superclass ::JObject
} else {
oo::class create ::ShippingMethodsData {
    superclass ::JObject
}
}

oo::define ::ShippingMethodsData {
    method initDefaults_ShippingMethodsData {} {
    }
    method initFields_ShippingMethodsData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.shipping.ShippingMethodsData} ::ShippingMethodsData

namespace eval ::ShippingMethodsData {
    variable SHIPPINGMETHODSORDERSUMMARIESValue {}
    variable SHIPPINGMETHODSORDERSUMMARIESSet 0
    proc staticGet_SHIPPINGMETHODSORDERSUMMARIES {} {
        variable SHIPPINGMETHODSORDERSUMMARIESValue
        variable SHIPPINGMETHODSORDERSUMMARIESSet
        if {!$SHIPPINGMETHODSORDERSUMMARIESSet} {
            set SHIPPINGMETHODSORDERSUMMARIESSet 1
            set SHIPPINGMETHODSORDERSUMMARIESValue "SHIPPINGMETHODS_ORDERSUMMARIES"
        }
        return $SHIPPINGMETHODSORDERSUMMARIESValue
    }
    proc staticSet_SHIPPINGMETHODSORDERSUMMARIES {value} {
        variable SHIPPINGMETHODSORDERSUMMARIESValue
        variable SHIPPINGMETHODSORDERSUMMARIESSet
        set SHIPPINGMETHODSORDERSUMMARIESSet 1
        set SHIPPINGMETHODSORDERSUMMARIESValue $value
    }
    variable SHIPPINGMETHODORDERSUMMARYValue {}
    variable SHIPPINGMETHODORDERSUMMARYSet 0
    proc staticGet_SHIPPINGMETHODORDERSUMMARY {} {
        variable SHIPPINGMETHODORDERSUMMARYValue
        variable SHIPPINGMETHODORDERSUMMARYSet
        if {!$SHIPPINGMETHODORDERSUMMARYSet} {
            set SHIPPINGMETHODORDERSUMMARYSet 1
            set SHIPPINGMETHODORDERSUMMARYValue "SHIPPINGMETHOD_ORDERSUMMARY"
        }
        return $SHIPPINGMETHODORDERSUMMARYValue
    }
    proc staticSet_SHIPPINGMETHODORDERSUMMARY {value} {
        variable SHIPPINGMETHODORDERSUMMARYValue
        variable SHIPPINGMETHODORDERSUMMARYSet
        set SHIPPINGMETHODORDERSUMMARYSet 1
        set SHIPPINGMETHODORDERSUMMARYValue $value
    }
    variable SHIPPINGMETHODSValue {}
    variable SHIPPINGMETHODSSet 0
    proc staticGet_SHIPPINGMETHODS {} {
        variable SHIPPINGMETHODSValue
        variable SHIPPINGMETHODSSet
        if {!$SHIPPINGMETHODSSet} {
            set SHIPPINGMETHODSSet 1
            set SHIPPINGMETHODSValue "SHIPPINGMETHODS"
        }
        return $SHIPPINGMETHODSValue
    }
    proc staticSet_SHIPPINGMETHODS {value} {
        variable SHIPPINGMETHODSValue
        variable SHIPPINGMETHODSSet
        set SHIPPINGMETHODSSet 1
        set SHIPPINGMETHODSValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "SHIPPINGMETHODS_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable SHIPPINGCOSTValue {}
    variable SHIPPINGCOSTSet 0
    proc staticGet_SHIPPINGCOST {} {
        variable SHIPPINGCOSTValue
        variable SHIPPINGCOSTSet
        if {!$SHIPPINGCOSTSet} {
            set SHIPPINGCOSTSet 1
            set SHIPPINGCOSTValue "SHIPPINGMETHOD_SHIPPINGCOST"
        }
        return $SHIPPINGCOSTValue
    }
    proc staticSet_SHIPPINGCOST {value} {
        variable SHIPPINGCOSTValue
        variable SHIPPINGCOSTSet
        set SHIPPINGCOSTSet 1
        set SHIPPINGCOSTValue $value
    }
    variable TAXRATEValue {}
    variable TAXRATESet 0
    proc staticGet_TAXRATE {} {
        variable TAXRATEValue
        variable TAXRATESet
        if {!$TAXRATESet} {
            set TAXRATESet 1
            set TAXRATEValue "SHIPPINGMETHOD_TAXRATE"
        }
        return $TAXRATEValue
    }
    proc staticSet_TAXRATE {value} {
        variable TAXRATEValue
        variable TAXRATESet
        set TAXRATESet 1
        set TAXRATEValue $value
    }
    variable SUBTOTALValue {}
    variable SUBTOTALSet 0
    proc staticGet_SUBTOTAL {} {
        variable SUBTOTALValue
        variable SUBTOTALSet
        if {!$SUBTOTALSet} {
            set SUBTOTALSet 1
            set SUBTOTALValue "SHIPPINGMETHOD_SUBTOTAL"
        }
        return $SUBTOTALValue
    }
    proc staticSet_SUBTOTAL {value} {
        variable SUBTOTALValue
        variable SUBTOTALSet
        set SUBTOTALSet 1
        set SUBTOTALValue $value
    }
    variable TAXValue {}
    variable TAXSet 0
    proc staticGet_TAX {} {
        variable TAXValue
        variable TAXSet
        if {!$TAXSet} {
            set TAXSet 1
            set TAXValue "SHIPPINGMETHOD_TAX"
        }
        return $TAXValue
    }
    proc staticSet_TAX {value} {
        variable TAXValue
        variable TAXSet
        set TAXSet 1
        set TAXValue $value
    }
    variable TOTALValue {}
    variable TOTALSet 0
    proc staticGet_TOTAL {} {
        variable TOTALValue
        variable TOTALSet
        if {!$TOTALSet} {
            set TOTALSet 1
            set TOTALValue "SHIPPINGMETHOD_TOTAL"
        }
        return $TOTALValue
    }
    proc staticSet_TOTAL {value} {
        variable TOTALValue
        variable TOTALSet
        set TOTALSet 1
        set TOTALValue $value
    }
}


