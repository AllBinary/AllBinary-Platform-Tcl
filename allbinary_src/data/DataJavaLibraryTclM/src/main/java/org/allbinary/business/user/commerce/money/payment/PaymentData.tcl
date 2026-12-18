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
# package org.allbinary.business.user.commerce.money.payment

if {[info object isa class ::PaymentData]} {
    oo::define ::PaymentData superclass ::JObject
} else {
oo::class create ::PaymentData {
    superclass ::JObject
}
}

oo::define ::PaymentData {
    method initDefaults_PaymentData {} {
    }
    method initFields_PaymentData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.PaymentData} ::PaymentData

namespace eval ::PaymentData {
    variable MINValue {}
    variable MINSet 0
    proc staticGet_MIN {} {
        variable MINValue
        variable MINSet
        if {!$MINSet} {
            set MINSet 1
            set MINValue 4
        }
        return $MINValue
    }
    proc staticSet_MIN {value} {
        variable MINValue
        variable MINSet
        set MINSet 1
        set MINValue $value
    }
    variable MAXValue {}
    variable MAXSet 0
    proc staticGet_MAX {} {
        variable MAXValue
        variable MAXSet
        if {!$MAXSet} {
            set MAXSet 1
            set MAXValue 19
        }
        return $MAXValue
    }
    proc staticSet_MAX {value} {
        variable MAXValue
        variable MAXSet
        set MAXSet 1
        set MAXValue $value
    }
    variable ADDNEWValue {}
    variable ADDNEWSet 0
    proc staticGet_ADDNEW {} {
        variable ADDNEWValue
        variable ADDNEWSet
        if {!$ADDNEWSet} {
            set ADDNEWSet 1
            set ADDNEWValue "Add New Payment"
        }
        return $ADDNEWValue
    }
    proc staticSet_ADDNEW {value} {
        variable ADDNEWValue
        variable ADDNEWSet
        set ADDNEWSet 1
        set ADDNEWValue $value
    }
    variable VIEWValue {}
    variable VIEWSet 0
    proc staticGet_VIEW {} {
        variable VIEWValue
        variable VIEWSet
        if {!$VIEWSet} {
            set VIEWSet 1
            set VIEWValue "View Payment"
        }
        return $VIEWValue
    }
    proc staticSet_VIEW {value} {
        variable VIEWValue
        variable VIEWSet
        set VIEWSet 1
        set VIEWValue $value
    }
    variable SELECTValue {}
    variable SELECTSet 0
    proc staticGet_SELECT {} {
        variable SELECTValue
        variable SELECTSet
        if {!$SELECTSet} {
            set SELECTSet 1
            set SELECTValue "Select Payment"
        }
        return $SELECTValue
    }
    proc staticSet_SELECT {value} {
        variable SELECTValue
        variable SELECTSet
        set SELECTSet 1
        set SELECTValue $value
    }
    variable CHANGEValue {}
    variable CHANGESet 0
    proc staticGet_CHANGE {} {
        variable CHANGEValue
        variable CHANGESet
        if {!$CHANGESet} {
            set CHANGESet 1
            set CHANGEValue "Change Payment"
        }
        return $CHANGEValue
    }
    proc staticSet_CHANGE {value} {
        variable CHANGEValue
        variable CHANGESet
        set CHANGESet 1
        set CHANGEValue $value
    }
    variable PAYMENTValue {}
    variable PAYMENTSet 0
    proc staticGet_PAYMENT {} {
        variable PAYMENTValue
        variable PAYMENTSet
        if {!$PAYMENTSet} {
            set PAYMENTSet 1
            set PAYMENTValue "PAYMENT"
        }
        return $PAYMENTValue
    }
    proc staticSet_PAYMENT {value} {
        variable PAYMENTValue
        variable PAYMENTSet
        set PAYMENTSet 1
        set PAYMENTValue $value
    }
    variable METHODValue {}
    variable METHODSet 0
    proc staticGet_METHOD {} {
        variable METHODValue
        variable METHODSet
        if {!$METHODSet} {
            set METHODSet 1
            set METHODValue "PAYMENT_METHOD"
        }
        return $METHODValue
    }
    proc staticSet_METHOD {value} {
        variable METHODValue
        variable METHODSet
        set METHODSet 1
        set METHODValue $value
    }
    variable IDValue {}
    variable IDSet 0
    proc staticGet_ID {} {
        variable IDValue
        variable IDSet
        if {!$IDSet} {
            set IDSet 1
            set IDValue "PAYMENT_ID"
        }
        return $IDValue
    }
    proc staticSet_ID {value} {
        variable IDValue
        variable IDSet
        set IDSet 1
        set IDValue $value
    }
    variable NUMBERValue {}
    variable NUMBERSet 0
    proc staticGet_NUMBER {} {
        variable NUMBERValue
        variable NUMBERSet
        if {!$NUMBERSet} {
            set NUMBERSet 1
            set NUMBERValue "PAYMENT_NUMBER"
        }
        return $NUMBERValue
    }
    proc staticSet_NUMBER {value} {
        variable NUMBERValue
        variable NUMBERSet
        set NUMBERSet 1
        set NUMBERValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "PAYMENT_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable TYPEValue {}
    variable TYPESet 0
    proc staticGet_TYPE {} {
        variable TYPEValue
        variable TYPESet
        if {!$TYPESet} {
            set TYPESet 1
            set TYPEValue "PAYMENT_TYPE"
        }
        return $TYPEValue
    }
    proc staticSet_TYPE {value} {
        variable TYPEValue
        variable TYPESet
        set TYPESet 1
        set TYPEValue $value
    }
    variable EXPIRATIONValue {}
    variable EXPIRATIONSet 0
    proc staticGet_EXPIRATION {} {
        variable EXPIRATIONValue
        variable EXPIRATIONSet
        if {!$EXPIRATIONSet} {
            set EXPIRATIONSet 1
            set EXPIRATIONValue "PAYMENT_EXPIRATION"
        }
        return $EXPIRATIONValue
    }
    proc staticSet_EXPIRATION {value} {
        variable EXPIRATIONValue
        variable EXPIRATIONSet
        set EXPIRATIONSet 1
        set EXPIRATIONValue $value
    }
    variable TENDERTYPEValue {}
    variable TENDERTYPESet 0
    proc staticGet_TENDERTYPE {} {
        variable TENDERTYPEValue
        variable TENDERTYPESet
        if {!$TENDERTYPESet} {
            set TENDERTYPESet 1
            set TENDERTYPEValue "PAYMENT_TENDERTYPE"
        }
        return $TENDERTYPEValue
    }
    proc staticSet_TENDERTYPE {value} {
        variable TENDERTYPEValue
        variable TENDERTYPESet
        set TENDERTYPESet 1
        set TENDERTYPEValue $value
    }
    variable TRANSACTIONTYPEValue {}
    variable TRANSACTIONTYPESet 0
    proc staticGet_TRANSACTIONTYPE {} {
        variable TRANSACTIONTYPEValue
        variable TRANSACTIONTYPESet
        if {!$TRANSACTIONTYPESet} {
            set TRANSACTIONTYPESet 1
            set TRANSACTIONTYPEValue "PAYMENT_TRANSACTIONTYPE"
        }
        return $TRANSACTIONTYPEValue
    }
    proc staticSet_TRANSACTIONTYPE {value} {
        variable TRANSACTIONTYPEValue
        variable TRANSACTIONTYPESet
        set TRANSACTIONTYPESet 1
        set TRANSACTIONTYPEValue $value
    }
    variable ABAValue {}
    variable ABASet 0
    proc staticGet_ABA {} {
        variable ABAValue
        variable ABASet
        if {!$ABASet} {
            set ABASet 1
            set ABAValue "PAYMENT_ABA"
        }
        return $ABAValue
    }
    proc staticSet_ABA {value} {
        variable ABAValue
        variable ABASet
        set ABASet 1
        set ABAValue $value
    }
    variable ACCOUNTValue {}
    variable ACCOUNTSet 0
    proc staticGet_ACCOUNT {} {
        variable ACCOUNTValue
        variable ACCOUNTSet
        if {!$ACCOUNTSet} {
            set ACCOUNTSet 1
            set ACCOUNTValue "PAYMENT_ACCOUNT"
        }
        return $ACCOUNTValue
    }
    proc staticSet_ACCOUNT {value} {
        variable ACCOUNTValue
        variable ACCOUNTSet
        set ACCOUNTSet 1
        set ACCOUNTValue $value
    }
    variable ACCOUNTTYPEValue {}
    variable ACCOUNTTYPESet 0
    proc staticGet_ACCOUNTTYPE {} {
        variable ACCOUNTTYPEValue
        variable ACCOUNTTYPESet
        if {!$ACCOUNTTYPESet} {
            set ACCOUNTTYPESet 1
            set ACCOUNTTYPEValue "PAYMENT_ACCOUNTTYPE"
        }
        return $ACCOUNTTYPEValue
    }
    proc staticSet_ACCOUNTTYPE {value} {
        variable ACCOUNTTYPEValue
        variable ACCOUNTTYPESet
        set ACCOUNTTYPESet 1
        set ACCOUNTTYPEValue $value
    }
    variable AUTHORIZATIONCODEValue {}
    variable AUTHORIZATIONCODESet 0
    proc staticGet_AUTHORIZATIONCODE {} {
        variable AUTHORIZATIONCODEValue
        variable AUTHORIZATIONCODESet
        if {!$AUTHORIZATIONCODESet} {
            set AUTHORIZATIONCODESet 1
            set AUTHORIZATIONCODEValue "PAYMENT_AUTHORIZATIONCODE"
        }
        return $AUTHORIZATIONCODEValue
    }
    proc staticSet_AUTHORIZATIONCODE {value} {
        variable AUTHORIZATIONCODEValue
        variable AUTHORIZATIONCODESet
        set AUTHORIZATIONCODESet 1
        set AUTHORIZATIONCODEValue $value
    }
    variable CHECKNUMBERValue {}
    variable CHECKNUMBERSet 0
    proc staticGet_CHECKNUMBER {} {
        variable CHECKNUMBERValue
        variable CHECKNUMBERSet
        if {!$CHECKNUMBERSet} {
            set CHECKNUMBERSet 1
            set CHECKNUMBERValue "PAYMENT_CHECKNUMBER"
        }
        return $CHECKNUMBERValue
    }
    proc staticSet_CHECKNUMBER {value} {
        variable CHECKNUMBERValue
        variable CHECKNUMBERSet
        set CHECKNUMBERSet 1
        set CHECKNUMBERValue $value
    }
    variable CHECKTYPEValue {}
    variable CHECKTYPESet 0
    proc staticGet_CHECKTYPE {} {
        variable CHECKTYPEValue
        variable CHECKTYPESet
        if {!$CHECKTYPESet} {
            set CHECKTYPESet 1
            set CHECKTYPEValue "PAYMENT_CHECKTYPE"
        }
        return $CHECKTYPEValue
    }
    proc staticSet_CHECKTYPE {value} {
        variable CHECKTYPEValue
        variable CHECKTYPESet
        set CHECKTYPESet 1
        set CHECKTYPEValue $value
    }
    variable DRIVERSLICENSEValue {}
    variable DRIVERSLICENSESet 0
    proc staticGet_DRIVERSLICENSE {} {
        variable DRIVERSLICENSEValue
        variable DRIVERSLICENSESet
        if {!$DRIVERSLICENSESet} {
            set DRIVERSLICENSESet 1
            set DRIVERSLICENSEValue "PAYMENT_DRIVERSLICENSE"
        }
        return $DRIVERSLICENSEValue
    }
    proc staticSet_DRIVERSLICENSE {value} {
        variable DRIVERSLICENSEValue
        variable DRIVERSLICENSESet
        set DRIVERSLICENSESet 1
        set DRIVERSLICENSEValue $value
    }
    variable MAGNETICINKCHECKREADERValue {}
    variable MAGNETICINKCHECKREADERSet 0
    proc staticGet_MAGNETICINKCHECKREADER {} {
        variable MAGNETICINKCHECKREADERValue
        variable MAGNETICINKCHECKREADERSet
        if {!$MAGNETICINKCHECKREADERSet} {
            set MAGNETICINKCHECKREADERSet 1
            set MAGNETICINKCHECKREADERValue "PAYMENT_MAGNETICINKCHECKREADER"
        }
        return $MAGNETICINKCHECKREADERValue
    }
    proc staticSet_MAGNETICINKCHECKREADER {value} {
        variable MAGNETICINKCHECKREADERValue
        variable MAGNETICINKCHECKREADERSet
        set MAGNETICINKCHECKREADERSet 1
        set MAGNETICINKCHECKREADERValue $value
    }
}


