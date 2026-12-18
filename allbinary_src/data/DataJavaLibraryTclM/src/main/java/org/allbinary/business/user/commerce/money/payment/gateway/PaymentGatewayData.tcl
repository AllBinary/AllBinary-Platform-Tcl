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
# package org.allbinary.business.user.commerce.money.payment.gateway

if {[info object isa class ::PaymentGatewayData]} {
    oo::define ::PaymentGatewayData superclass ::JObject
} else {
oo::class create ::PaymentGatewayData {
    superclass ::JObject
}
}

oo::define ::PaymentGatewayData {
    method initDefaults_PaymentGatewayData {} {
        my variable key
        set key {}
    }
    method initFields_PaymentGatewayData {} {
        
        return
    }
    
    constructor {value} {
        my initDefaults_PaymentGatewayData
        next
        my jset key $value
    }
    

    method toString {} {
        return [my jget key]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData} ::PaymentGatewayData

namespace eval ::PaymentGatewayData {
    variable CRYPTNUMValue {}
    variable CRYPTNUMSet 0
    proc staticGet_CRYPTNUM {} {
        variable CRYPTNUMValue
        variable CRYPTNUMSet
        if {!$CRYPTNUMSet} {
            set CRYPTNUMSet 1
            set CRYPTNUMValue 5
        }
        return $CRYPTNUMValue
    }
    proc staticSet_CRYPTNUM {value} {
        variable CRYPTNUMValue
        variable CRYPTNUMSet
        set CRYPTNUMSet 1
        set CRYPTNUMValue $value
    }
    variable IDValue {}
    variable IDSet 0
    proc staticGet_ID {} {
        variable IDValue
        variable IDSet
        if {!$IDSet} {
            set IDSet 1
            set IDValue [::PaymentGatewayData new "PAYMENTGATEWAY_ID"]
        }
        return $IDValue
    }
    proc staticSet_ID {value} {
        variable IDValue
        variable IDSet
        set IDSet 1
        set IDValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue [::PaymentGatewayData new "PAYMENTGATEWAY_NAME"]
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable VALUEValue {}
    variable VALUESet 0
    proc staticGet_VALUE {} {
        variable VALUEValue
        variable VALUESet
        if {!$VALUESet} {
            set VALUESet 1
            set VALUEValue [::PaymentGatewayData new "PAYMENTGATEWAY_VALUE"]
        }
        return $VALUEValue
    }
    proc staticSet_VALUE {value} {
        variable VALUEValue
        variable VALUESet
        set VALUESet 1
        set VALUEValue $value
    }
    variable PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEValue {}
    variable PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACESet 0
    proc staticGet_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE {} {
        variable PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEValue
        variable PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACESet
        if {!$PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACESet} {
            set PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACESet 1
            set PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEValue [::PaymentGatewayData new "PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE"]
        }
        return $PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEValue
    }
    proc staticSet_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE {value} {
        variable PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEValue
        variable PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACESet
        set PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACESet 1
        set PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEValue $value
    }
    variable PAYMENTPROCESSORINTERFACEFACTORYINTERFACEValue {}
    variable PAYMENTPROCESSORINTERFACEFACTORYINTERFACESet 0
    proc staticGet_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE {} {
        variable PAYMENTPROCESSORINTERFACEFACTORYINTERFACEValue
        variable PAYMENTPROCESSORINTERFACEFACTORYINTERFACESet
        if {!$PAYMENTPROCESSORINTERFACEFACTORYINTERFACESet} {
            set PAYMENTPROCESSORINTERFACEFACTORYINTERFACESet 1
            set PAYMENTPROCESSORINTERFACEFACTORYINTERFACEValue [::PaymentGatewayData new "PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE"]
        }
        return $PAYMENTPROCESSORINTERFACEFACTORYINTERFACEValue
    }
    proc staticSet_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE {value} {
        variable PAYMENTPROCESSORINTERFACEFACTORYINTERFACEValue
        variable PAYMENTPROCESSORINTERFACEFACTORYINTERFACESet
        set PAYMENTPROCESSORINTERFACEFACTORYINTERFACESet 1
        set PAYMENTPROCESSORINTERFACEFACTORYINTERFACEValue $value
    }
    variable MODEValue {}
    variable MODESet 0
    proc staticGet_MODE {} {
        variable MODEValue
        variable MODESet
        if {!$MODESet} {
            set MODESet 1
            set MODEValue [::PaymentGatewayData new "MODE"]
        }
        return $MODEValue
    }
    proc staticSet_MODE {value} {
        variable MODEValue
        variable MODESet
        set MODESet 1
        set MODEValue $value
    }
    variable SERVERPROTOCOLValue {}
    variable SERVERPROTOCOLSet 0
    proc staticGet_SERVERPROTOCOL {} {
        variable SERVERPROTOCOLValue
        variable SERVERPROTOCOLSet
        if {!$SERVERPROTOCOLSet} {
            set SERVERPROTOCOLSet 1
            set SERVERPROTOCOLValue [::PaymentGatewayData new "SERVERPROTOCOL"]
        }
        return $SERVERPROTOCOLValue
    }
    proc staticSet_SERVERPROTOCOL {value} {
        variable SERVERPROTOCOLValue
        variable SERVERPROTOCOLSet
        set SERVERPROTOCOLSet 1
        set SERVERPROTOCOLValue $value
    }
    variable SERVERValue {}
    variable SERVERSet 0
    proc staticGet_SERVER {} {
        variable SERVERValue
        variable SERVERSet
        if {!$SERVERSet} {
            set SERVERSet 1
            set SERVERValue [::PaymentGatewayData new "SERVER"]
        }
        return $SERVERValue
    }
    proc staticSet_SERVER {value} {
        variable SERVERValue
        variable SERVERSet
        set SERVERSet 1
        set SERVERValue $value
    }
    variable SERVERPORTValue {}
    variable SERVERPORTSet 0
    proc staticGet_SERVERPORT {} {
        variable SERVERPORTValue
        variable SERVERPORTSet
        if {!$SERVERPORTSet} {
            set SERVERPORTSet 1
            set SERVERPORTValue [::PaymentGatewayData new "SERVERPORT"]
        }
        return $SERVERPORTValue
    }
    proc staticSet_SERVERPORT {value} {
        variable SERVERPORTValue
        variable SERVERPORTSet
        set SERVERPORTSet 1
        set SERVERPORTValue $value
    }
    variable SERVERPATHValue {}
    variable SERVERPATHSet 0
    proc staticGet_SERVERPATH {} {
        variable SERVERPATHValue
        variable SERVERPATHSet
        if {!$SERVERPATHSet} {
            set SERVERPATHSet 1
            set SERVERPATHValue [::PaymentGatewayData new "SERVERPATH"]
        }
        return $SERVERPATHValue
    }
    proc staticSet_SERVERPATH {value} {
        variable SERVERPATHValue
        variable SERVERPATHSet
        set SERVERPATHSet 1
        set SERVERPATHValue $value
    }
    variable TESTPROTOCOLValue {}
    variable TESTPROTOCOLSet 0
    proc staticGet_TESTPROTOCOL {} {
        variable TESTPROTOCOLValue
        variable TESTPROTOCOLSet
        if {!$TESTPROTOCOLSet} {
            set TESTPROTOCOLSet 1
            set TESTPROTOCOLValue [::PaymentGatewayData new "TESTSERVERPROTOCOL"]
        }
        return $TESTPROTOCOLValue
    }
    proc staticSet_TESTPROTOCOL {value} {
        variable TESTPROTOCOLValue
        variable TESTPROTOCOLSet
        set TESTPROTOCOLSet 1
        set TESTPROTOCOLValue $value
    }
    variable TESTSERVERValue {}
    variable TESTSERVERSet 0
    proc staticGet_TESTSERVER {} {
        variable TESTSERVERValue
        variable TESTSERVERSet
        if {!$TESTSERVERSet} {
            set TESTSERVERSet 1
            set TESTSERVERValue [::PaymentGatewayData new "TESTSERVER"]
        }
        return $TESTSERVERValue
    }
    proc staticSet_TESTSERVER {value} {
        variable TESTSERVERValue
        variable TESTSERVERSet
        set TESTSERVERSet 1
        set TESTSERVERValue $value
    }
    variable TESTPORTValue {}
    variable TESTPORTSet 0
    proc staticGet_TESTPORT {} {
        variable TESTPORTValue
        variable TESTPORTSet
        if {!$TESTPORTSet} {
            set TESTPORTSet 1
            set TESTPORTValue [::PaymentGatewayData new "TESTPORT"]
        }
        return $TESTPORTValue
    }
    proc staticSet_TESTPORT {value} {
        variable TESTPORTValue
        variable TESTPORTSet
        set TESTPORTSet 1
        set TESTPORTValue $value
    }
    variable TESTPATHValue {}
    variable TESTPATHSet 0
    proc staticGet_TESTPATH {} {
        variable TESTPATHValue
        variable TESTPATHSet
        if {!$TESTPATHSet} {
            set TESTPATHSet 1
            set TESTPATHValue [::PaymentGatewayData new "TESTSERVERPATH"]
        }
        return $TESTPATHValue
    }
    proc staticSet_TESTPATH {value} {
        variable TESTPATHValue
        variable TESTPATHSet
        set TESTPATHSet 1
        set TESTPATHValue $value
    }
    variable TIMEOUTValue {}
    variable TIMEOUTSet 0
    proc staticGet_TIMEOUT {} {
        variable TIMEOUTValue
        variable TIMEOUTSet
        if {!$TIMEOUTSet} {
            set TIMEOUTSet 1
            set TIMEOUTValue [::PaymentGatewayData new "TIMEOUT"]
        }
        return $TIMEOUTValue
    }
    proc staticSet_TIMEOUT {value} {
        variable TIMEOUTValue
        variable TIMEOUTSet
        set TIMEOUTSet 1
        set TIMEOUTValue $value
    }
    variable PROXYPROTOCOLValue {}
    variable PROXYPROTOCOLSet 0
    proc staticGet_PROXYPROTOCOL {} {
        variable PROXYPROTOCOLValue
        variable PROXYPROTOCOLSet
        if {!$PROXYPROTOCOLSet} {
            set PROXYPROTOCOLSet 1
            set PROXYPROTOCOLValue [::PaymentGatewayData new "PROXYPROTOCOL"]
        }
        return $PROXYPROTOCOLValue
    }
    proc staticSet_PROXYPROTOCOL {value} {
        variable PROXYPROTOCOLValue
        variable PROXYPROTOCOLSet
        set PROXYPROTOCOLSet 1
        set PROXYPROTOCOLValue $value
    }
    variable PROXYSERVERValue {}
    variable PROXYSERVERSet 0
    proc staticGet_PROXYSERVER {} {
        variable PROXYSERVERValue
        variable PROXYSERVERSet
        if {!$PROXYSERVERSet} {
            set PROXYSERVERSet 1
            set PROXYSERVERValue [::PaymentGatewayData new "PROXYSERVER"]
        }
        return $PROXYSERVERValue
    }
    proc staticSet_PROXYSERVER {value} {
        variable PROXYSERVERValue
        variable PROXYSERVERSet
        set PROXYSERVERSet 1
        set PROXYSERVERValue $value
    }
    variable PROXYPATHValue {}
    variable PROXYPATHSet 0
    proc staticGet_PROXYPATH {} {
        variable PROXYPATHValue
        variable PROXYPATHSet
        if {!$PROXYPATHSet} {
            set PROXYPATHSet 1
            set PROXYPATHValue [::PaymentGatewayData new "PROXYPATH"]
        }
        return $PROXYPATHValue
    }
    proc staticSet_PROXYPATH {value} {
        variable PROXYPATHValue
        variable PROXYPATHSet
        set PROXYPATHSet 1
        set PROXYPATHValue $value
    }
    variable PROXYUSERNAMEValue {}
    variable PROXYUSERNAMESet 0
    proc staticGet_PROXYUSERNAME {} {
        variable PROXYUSERNAMEValue
        variable PROXYUSERNAMESet
        if {!$PROXYUSERNAMESet} {
            set PROXYUSERNAMESet 1
            set PROXYUSERNAMEValue [::PaymentGatewayData new "PROXYUSERNAME"]
        }
        return $PROXYUSERNAMEValue
    }
    proc staticSet_PROXYUSERNAME {value} {
        variable PROXYUSERNAMEValue
        variable PROXYUSERNAMESet
        set PROXYUSERNAMESet 1
        set PROXYUSERNAMEValue $value
    }
    variable PROXYPASSWORDValue {}
    variable PROXYPASSWORDSet 0
    proc staticGet_PROXYPASSWORD {} {
        variable PROXYPASSWORDValue
        variable PROXYPASSWORDSet
        if {!$PROXYPASSWORDSet} {
            set PROXYPASSWORDSet 1
            set PROXYPASSWORDValue [::PaymentGatewayData new "PROXYPASSWORD"]
        }
        return $PROXYPASSWORDValue
    }
    proc staticSet_PROXYPASSWORD {value} {
        variable PROXYPASSWORDValue
        variable PROXYPASSWORDSet
        set PROXYPASSWORDSet 1
        set PROXYPASSWORDValue $value
    }
    variable PROXYPORTValue {}
    variable PROXYPORTSet 0
    proc staticGet_PROXYPORT {} {
        variable PROXYPORTValue
        variable PROXYPORTSet
        if {!$PROXYPORTSet} {
            set PROXYPORTSet 1
            set PROXYPORTValue [::PaymentGatewayData new "PROXYPORT"]
        }
        return $PROXYPORTValue
    }
    proc staticSet_PROXYPORT {value} {
        variable PROXYPORTValue
        variable PROXYPORTSet
        set PROXYPORTSet 1
        set PROXYPORTValue $value
    }
    variable PROXYTIMEOUTValue {}
    variable PROXYTIMEOUTSet 0
    proc staticGet_PROXYTIMEOUT {} {
        variable PROXYTIMEOUTValue
        variable PROXYTIMEOUTSet
        if {!$PROXYTIMEOUTSet} {
            set PROXYTIMEOUTSet 1
            set PROXYTIMEOUTValue [::PaymentGatewayData new "PROXYTIMEOUT"]
        }
        return $PROXYTIMEOUTValue
    }
    proc staticSet_PROXYTIMEOUT {value} {
        variable PROXYTIMEOUTValue
        variable PROXYTIMEOUTSet
        set PROXYTIMEOUTSet 1
        set PROXYTIMEOUTValue $value
    }
    variable SPECIAL1Value {}
    variable SPECIAL1Set 0
    proc staticGet_SPECIAL1 {} {
        variable SPECIAL1Value
        variable SPECIAL1Set
        if {!$SPECIAL1Set} {
            set SPECIAL1Set 1
            set SPECIAL1Value [::PaymentGatewayData new "SPECIAL1"]
        }
        return $SPECIAL1Value
    }
    proc staticSet_SPECIAL1 {value} {
        variable SPECIAL1Value
        variable SPECIAL1Set
        set SPECIAL1Set 1
        set SPECIAL1Value $value
    }
    variable SPECIAL2Value {}
    variable SPECIAL2Set 0
    proc staticGet_SPECIAL2 {} {
        variable SPECIAL2Value
        variable SPECIAL2Set
        if {!$SPECIAL2Set} {
            set SPECIAL2Set 1
            set SPECIAL2Value [::PaymentGatewayData new "SPECIAL2"]
        }
        return $SPECIAL2Value
    }
    proc staticSet_SPECIAL2 {value} {
        variable SPECIAL2Value
        variable SPECIAL2Set
        set SPECIAL2Set 1
        set SPECIAL2Value $value
    }
    variable SPECIAL3Value {}
    variable SPECIAL3Set 0
    proc staticGet_SPECIAL3 {} {
        variable SPECIAL3Value
        variable SPECIAL3Set
        if {!$SPECIAL3Set} {
            set SPECIAL3Set 1
            set SPECIAL3Value [::PaymentGatewayData new "SPECIAL3"]
        }
        return $SPECIAL3Value
    }
    proc staticSet_SPECIAL3 {value} {
        variable SPECIAL3Value
        variable SPECIAL3Set
        set SPECIAL3Set 1
        set SPECIAL3Value $value
    }
    variable SPECIAL4Value {}
    variable SPECIAL4Set 0
    proc staticGet_SPECIAL4 {} {
        variable SPECIAL4Value
        variable SPECIAL4Set
        if {!$SPECIAL4Set} {
            set SPECIAL4Set 1
            set SPECIAL4Value [::PaymentGatewayData new "SPECIAL4"]
        }
        return $SPECIAL4Value
    }
    proc staticSet_SPECIAL4 {value} {
        variable SPECIAL4Value
        variable SPECIAL4Set
        set SPECIAL4Set 1
        set SPECIAL4Value $value
    }
    variable SPECIAL5Value {}
    variable SPECIAL5Set 0
    proc staticGet_SPECIAL5 {} {
        variable SPECIAL5Value
        variable SPECIAL5Set
        if {!$SPECIAL5Set} {
            set SPECIAL5Set 1
            set SPECIAL5Value [::PaymentGatewayData new "SPECIAL5"]
        }
        return $SPECIAL5Value
    }
    proc staticSet_SPECIAL5 {value} {
        variable SPECIAL5Value
        variable SPECIAL5Set
        set SPECIAL5Set 1
        set SPECIAL5Value $value
    }
    variable SPECIAL6Value {}
    variable SPECIAL6Set 0
    proc staticGet_SPECIAL6 {} {
        variable SPECIAL6Value
        variable SPECIAL6Set
        if {!$SPECIAL6Set} {
            set SPECIAL6Set 1
            set SPECIAL6Value [::PaymentGatewayData new "SPECIAL6"]
        }
        return $SPECIAL6Value
    }
    proc staticSet_SPECIAL6 {value} {
        variable SPECIAL6Value
        variable SPECIAL6Set
        set SPECIAL6Set 1
        set SPECIAL6Value $value
    }
    variable SPECIAL7Value {}
    variable SPECIAL7Set 0
    proc staticGet_SPECIAL7 {} {
        variable SPECIAL7Value
        variable SPECIAL7Set
        if {!$SPECIAL7Set} {
            set SPECIAL7Set 1
            set SPECIAL7Value [::PaymentGatewayData new "SPECIAL7"]
        }
        return $SPECIAL7Value
    }
    proc staticSet_SPECIAL7 {value} {
        variable SPECIAL7Value
        variable SPECIAL7Set
        set SPECIAL7Set 1
        set SPECIAL7Value $value
    }
    variable SPECIAL8Value {}
    variable SPECIAL8Set 0
    proc staticGet_SPECIAL8 {} {
        variable SPECIAL8Value
        variable SPECIAL8Set
        if {!$SPECIAL8Set} {
            set SPECIAL8Set 1
            set SPECIAL8Value [::PaymentGatewayData new "SPECIAL8"]
        }
        return $SPECIAL8Value
    }
    proc staticSet_SPECIAL8 {value} {
        variable SPECIAL8Value
        variable SPECIAL8Set
        set SPECIAL8Set 1
        set SPECIAL8Value $value
    }
    variable SPECIAL9Value {}
    variable SPECIAL9Set 0
    proc staticGet_SPECIAL9 {} {
        variable SPECIAL9Value
        variable SPECIAL9Set
        if {!$SPECIAL9Set} {
            set SPECIAL9Set 1
            set SPECIAL9Value [::PaymentGatewayData new "SPECIAL9"]
        }
        return $SPECIAL9Value
    }
    proc staticSet_SPECIAL9 {value} {
        variable SPECIAL9Value
        variable SPECIAL9Set
        set SPECIAL9Set 1
        set SPECIAL9Value $value
    }
}


