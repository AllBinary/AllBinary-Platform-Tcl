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

if {[info object isa class ::BillingAddressData]} {
    oo::define ::BillingAddressData superclass ::JObject
} else {
oo::class create ::BillingAddressData {
    superclass ::JObject
}
}

oo::define ::BillingAddressData {
    method initDefaults_BillingAddressData {} {
    }
    method initFields_BillingAddressData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.address.BillingAddressData} ::BillingAddressData

namespace eval ::BillingAddressData {
    variable MAXValue {}
    variable MAXSet 0
    proc staticGet_MAX {} {
        variable MAXValue
        variable MAXSet
        if {!$MAXSet} {
            set MAXSet 1
            set MAXValue 255
        }
        return $MAXValue
    }
    proc staticSet_MAX {value} {
        variable MAXValue
        variable MAXSet
        set MAXSet 1
        set MAXValue $value
    }
    variable MINValue {}
    variable MINSet 0
    proc staticGet_MIN {} {
        variable MINValue
        variable MINSet
        if {!$MINSet} {
            set MINSet 1
            set MINValue 0
        }
        return $MINValue
    }
    proc staticSet_MIN {value} {
        variable MINValue
        variable MINSet
        set MINSet 1
        set MINValue $value
    }
    variable MULTIPLEValue {}
    variable MULTIPLESet 0
    proc staticGet_MULTIPLE {} {
        variable MULTIPLEValue
        variable MULTIPLESet
        if {!$MULTIPLESet} {
            set MULTIPLESet 1
            set MULTIPLEValue "BILLINGADDRESSES"
        }
        return $MULTIPLEValue
    }
    proc staticSet_MULTIPLE {value} {
        variable MULTIPLEValue
        variable MULTIPLESet
        set MULTIPLESet 1
        set MULTIPLEValue $value
    }
    variable STATESValue {}
    variable STATESSet 0
    proc staticGet_STATES {} {
        variable STATESValue
        variable STATESSet
        if {!$STATESSet} {
            set STATESSet 1
            set STATESValue "BILLINGADDRESS_STATES"
        }
        return $STATESValue
    }
    proc staticSet_STATES {value} {
        variable STATESValue
        variable STATESSet
        set STATESSet 1
        set STATESValue $value
    }
    variable SETTOSHIPPINGADDRESSValue {}
    variable SETTOSHIPPINGADDRESSSet 0
    proc staticGet_SETTOSHIPPINGADDRESS {} {
        variable SETTOSHIPPINGADDRESSValue
        variable SETTOSHIPPINGADDRESSSet
        if {!$SETTOSHIPPINGADDRESSSet} {
            set SETTOSHIPPINGADDRESSSet 1
            set SETTOSHIPPINGADDRESSValue "Set To Shipping Address"
        }
        return $SETTOSHIPPINGADDRESSValue
    }
    proc staticSet_SETTOSHIPPINGADDRESS {value} {
        variable SETTOSHIPPINGADDRESSValue
        variable SETTOSHIPPINGADDRESSSet
        set SETTOSHIPPINGADDRESSSet 1
        set SETTOSHIPPINGADDRESSValue $value
    }
    variable SELECTValue {}
    variable SELECTSet 0
    proc staticGet_SELECT {} {
        variable SELECTValue
        variable SELECTSet
        if {!$SELECTSet} {
            set SELECTSet 1
            set SELECTValue "Select Billing Address"
        }
        return $SELECTValue
    }
    proc staticSet_SELECT {value} {
        variable SELECTValue
        variable SELECTSet
        set SELECTSet 1
        set SELECTValue $value
    }
    variable SETTOSHIPPINGADDRESSNAMEValue {}
    variable SETTOSHIPPINGADDRESSNAMESet 0
    proc staticGet_SETTOSHIPPINGADDRESSNAME {} {
        variable SETTOSHIPPINGADDRESSNAMEValue
        variable SETTOSHIPPINGADDRESSNAMESet
        if {!$SETTOSHIPPINGADDRESSNAMESet} {
            set SETTOSHIPPINGADDRESSNAMESet 1
            set SETTOSHIPPINGADDRESSNAMEValue "SETTOSHIPPINGADDRESS"
        }
        return $SETTOSHIPPINGADDRESSNAMEValue
    }
    proc staticSet_SETTOSHIPPINGADDRESSNAME {value} {
        variable SETTOSHIPPINGADDRESSNAMEValue
        variable SETTOSHIPPINGADDRESSNAMESet
        set SETTOSHIPPINGADDRESSNAMESet 1
        set SETTOSHIPPINGADDRESSNAMEValue $value
    }
    variable BILLINGADDRESSESValue {}
    variable BILLINGADDRESSESSet 0
    proc staticGet_BILLINGADDRESSES {} {
        variable BILLINGADDRESSESValue
        variable BILLINGADDRESSESSet
        if {!$BILLINGADDRESSESSet} {
            set BILLINGADDRESSESSet 1
            set BILLINGADDRESSESValue "BILLINGADDRESSES"
        }
        return $BILLINGADDRESSESValue
    }
    proc staticSet_BILLINGADDRESSES {value} {
        variable BILLINGADDRESSESValue
        variable BILLINGADDRESSESSet
        set BILLINGADDRESSESSet 1
        set BILLINGADDRESSESValue $value
    }
    variable BILLINGADDRESSValue {}
    variable BILLINGADDRESSSet 0
    proc staticGet_BILLINGADDRESS {} {
        variable BILLINGADDRESSValue
        variable BILLINGADDRESSSet
        if {!$BILLINGADDRESSSet} {
            set BILLINGADDRESSSet 1
            set BILLINGADDRESSValue "BILLINGADDRESS"
        }
        return $BILLINGADDRESSValue
    }
    proc staticSet_BILLINGADDRESS {value} {
        variable BILLINGADDRESSValue
        variable BILLINGADDRESSSet
        set BILLINGADDRESSSet 1
        set BILLINGADDRESSValue $value
    }
    variable IDValue {}
    variable IDSet 0
    proc staticGet_ID {} {
        variable IDValue
        variable IDSet
        if {!$IDSet} {
            set IDSet 1
            set IDValue "BILLINGADDRESS_ID"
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
            set ADDRESSValue "BILLINGADDRESS_ADDRESS"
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
            set NAMEValue "BILLINGADDRESS_NAME"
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
            set STREETValue "BILLINGADDRESS_STREET"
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
            set CITYValue "BILLINGADDRESS_CITY"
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
            set STATEValue "BILLINGADDRESS_STATE"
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
            set CODEValue "BILLINGADDRESS_CODE"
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
            set COUNTRYValue "BILLINGADDRESS_COUNTRY"
        }
        return $COUNTRYValue
    }
    proc staticSet_COUNTRY {value} {
        variable COUNTRYValue
        variable COUNTRYSet
        set COUNTRYSet 1
        set COUNTRYValue $value
    }
}


