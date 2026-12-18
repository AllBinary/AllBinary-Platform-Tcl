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
# package org.allbinary.business.user.address

if {[info object isa class ::ShippingAddressData]} {
    oo::define ::ShippingAddressData superclass ::JObject
} else {
oo::class create ::ShippingAddressData {
    superclass ::JObject
}
}

oo::define ::ShippingAddressData {
    method initDefaults_ShippingAddressData {} {
    }
    method initFields_ShippingAddressData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.address.ShippingAddressData} ::ShippingAddressData

namespace eval ::ShippingAddressData {
    variable SETTOBILLINGADDRESSValue {}
    variable SETTOBILLINGADDRESSSet 0
    proc staticGet_SETTOBILLINGADDRESS {} {
        variable SETTOBILLINGADDRESSValue
        variable SETTOBILLINGADDRESSSet
        if {!$SETTOBILLINGADDRESSSet} {
            set SETTOBILLINGADDRESSSet 1
            set SETTOBILLINGADDRESSValue "Set To Billing Address"
        }
        return $SETTOBILLINGADDRESSValue
    }
    proc staticSet_SETTOBILLINGADDRESS {value} {
        variable SETTOBILLINGADDRESSValue
        variable SETTOBILLINGADDRESSSet
        set SETTOBILLINGADDRESSSet 1
        set SETTOBILLINGADDRESSValue $value
    }
    variable SELECTValue {}
    variable SELECTSet 0
    proc staticGet_SELECT {} {
        variable SELECTValue
        variable SELECTSet
        if {!$SELECTSet} {
            set SELECTSet 1
            set SELECTValue "Select Shipping Address"
        }
        return $SELECTValue
    }
    proc staticSet_SELECT {value} {
        variable SELECTValue
        variable SELECTSet
        set SELECTSet 1
        set SELECTValue $value
    }
    variable SELECTNAMEValue {}
    variable SELECTNAMESet 0
    proc staticGet_SELECTNAME {} {
        variable SELECTNAMEValue
        variable SELECTNAMESet
        if {!$SELECTNAMESet} {
            set SELECTNAMESet 1
            set SELECTNAMEValue "SELECTSHIPPINGADDRESS"
        }
        return $SELECTNAMEValue
    }
    proc staticSet_SELECTNAME {value} {
        variable SELECTNAMEValue
        variable SELECTNAMESet
        set SELECTNAMESet 1
        set SELECTNAMEValue $value
    }
    variable MULTIPLEValue {}
    variable MULTIPLESet 0
    proc staticGet_MULTIPLE {} {
        variable MULTIPLEValue
        variable MULTIPLESet
        if {!$MULTIPLESet} {
            set MULTIPLESet 1
            set MULTIPLEValue "SHIPPINGADDRESSES"
        }
        return $MULTIPLEValue
    }
    proc staticSet_MULTIPLE {value} {
        variable MULTIPLEValue
        variable MULTIPLESet
        set MULTIPLESet 1
        set MULTIPLEValue $value
    }
    variable SHIPPINGADDRESSESValue {}
    variable SHIPPINGADDRESSESSet 0
    proc staticGet_SHIPPINGADDRESSES {} {
        variable SHIPPINGADDRESSESValue
        variable SHIPPINGADDRESSESSet
        if {!$SHIPPINGADDRESSESSet} {
            set SHIPPINGADDRESSESSet 1
            set SHIPPINGADDRESSESValue "SHIPPINGADDRESSES"
        }
        return $SHIPPINGADDRESSESValue
    }
    proc staticSet_SHIPPINGADDRESSES {value} {
        variable SHIPPINGADDRESSESValue
        variable SHIPPINGADDRESSESSet
        set SHIPPINGADDRESSESSet 1
        set SHIPPINGADDRESSESValue $value
    }
    variable SHIPPINGADDRESSValue {}
    variable SHIPPINGADDRESSSet 0
    proc staticGet_SHIPPINGADDRESS {} {
        variable SHIPPINGADDRESSValue
        variable SHIPPINGADDRESSSet
        if {!$SHIPPINGADDRESSSet} {
            set SHIPPINGADDRESSSet 1
            set SHIPPINGADDRESSValue "SHIPPINGADDRESS"
        }
        return $SHIPPINGADDRESSValue
    }
    proc staticSet_SHIPPINGADDRESS {value} {
        variable SHIPPINGADDRESSValue
        variable SHIPPINGADDRESSSet
        set SHIPPINGADDRESSSet 1
        set SHIPPINGADDRESSValue $value
    }
    variable IDValue {}
    variable IDSet 0
    proc staticGet_ID {} {
        variable IDValue
        variable IDSet
        if {!$IDSet} {
            set IDSet 1
            set IDValue "SHIPPINGADDRESS_ID"
        }
        return $IDValue
    }
    proc staticSet_ID {value} {
        variable IDValue
        variable IDSet
        set IDSet 1
        set IDValue $value
    }
    variable ADDRESSValue {}
    variable ADDRESSSet 0
    proc staticGet_ADDRESS {} {
        variable ADDRESSValue
        variable ADDRESSSet
        if {!$ADDRESSSet} {
            set ADDRESSSet 1
            set ADDRESSValue "SHIPPINGADDRESS_ADDRESS"
        }
        return $ADDRESSValue
    }
    proc staticSet_ADDRESS {value} {
        variable ADDRESSValue
        variable ADDRESSSet
        set ADDRESSSet 1
        set ADDRESSValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "SHIPPINGADDRESS_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable STREETValue {}
    variable STREETSet 0
    proc staticGet_STREET {} {
        variable STREETValue
        variable STREETSet
        if {!$STREETSet} {
            set STREETSet 1
            set STREETValue "SHIPPINGADDRESS_STREET"
        }
        return $STREETValue
    }
    proc staticSet_STREET {value} {
        variable STREETValue
        variable STREETSet
        set STREETSet 1
        set STREETValue $value
    }
    variable CITYValue {}
    variable CITYSet 0
    proc staticGet_CITY {} {
        variable CITYValue
        variable CITYSet
        if {!$CITYSet} {
            set CITYSet 1
            set CITYValue "SHIPPINGADDRESS_CITY"
        }
        return $CITYValue
    }
    proc staticSet_CITY {value} {
        variable CITYValue
        variable CITYSet
        set CITYSet 1
        set CITYValue $value
    }
    variable STATEValue {}
    variable STATESet 0
    proc staticGet_STATE {} {
        variable STATEValue
        variable STATESet
        if {!$STATESet} {
            set STATESet 1
            set STATEValue "SHIPPINGADDRESS_STATE"
        }
        return $STATEValue
    }
    proc staticSet_STATE {value} {
        variable STATEValue
        variable STATESet
        set STATESet 1
        set STATEValue $value
    }
    variable CODEValue {}
    variable CODESet 0
    proc staticGet_CODE {} {
        variable CODEValue
        variable CODESet
        if {!$CODESet} {
            set CODESet 1
            set CODEValue "SHIPPINGADDRESS_CODE"
        }
        return $CODEValue
    }
    proc staticSet_CODE {value} {
        variable CODEValue
        variable CODESet
        set CODESet 1
        set CODEValue $value
    }
    variable COUNTRYValue {}
    variable COUNTRYSet 0
    proc staticGet_COUNTRY {} {
        variable COUNTRYValue
        variable COUNTRYSet
        if {!$COUNTRYSet} {
            set COUNTRYSet 1
            set COUNTRYValue "SHIPPINGADDRESS_COUNTRY"
        }
        return $COUNTRYValue
    }
    proc staticSet_COUNTRY {value} {
        variable COUNTRYValue
        variable COUNTRYSet
        set COUNTRYSet 1
        set COUNTRYValue $value
    }
    variable TAXValue {}
    variable TAXSet 0
    proc staticGet_TAX {} {
        variable TAXValue
        variable TAXSet
        if {!$TAXSet} {
            set TAXSet 1
            set TAXValue "SHIPPINGADDRESS_TAX"
        }
        return $TAXValue
    }
    proc staticSet_TAX {value} {
        variable TAXValue
        variable TAXSet
        set TAXSet 1
        set TAXValue $value
    }
}


