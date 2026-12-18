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
# package org.allbinary.business.user.commerce.inventory.order

if {[info object isa class ::OrderHistoryData]} {
    oo::define ::OrderHistoryData superclass ::JObject
} else {
oo::class create ::OrderHistoryData {
    superclass ::JObject
}
}

oo::define ::OrderHistoryData {
    method initDefaults_OrderHistoryData {} {
    }
    method initFields_OrderHistoryData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.order.OrderHistoryData} ::OrderHistoryData

namespace eval ::OrderHistoryData {
    variable MAXIDLENValue {}
    variable MAXIDLENSet 0
    proc staticGet_MAXIDLEN {} {
        variable MAXIDLENValue
        variable MAXIDLENSet
        if {!$MAXIDLENSet} {
            set MAXIDLENSet 1
            set MAXIDLENValue 19
        }
        return $MAXIDLENValue
    }
    proc staticSet_MAXIDLEN {value} {
        variable MAXIDLENValue
        variable MAXIDLENSet
        set MAXIDLENSet 1
        set MAXIDLENValue $value
    }
    variable DATEDELTAValue {}
    variable DATEDELTASet 0
    proc staticGet_DATEDELTA {} {
        variable DATEDELTAValue
        variable DATEDELTASet
        if {!$DATEDELTASet} {
            set DATEDELTASet 1
            set DATEDELTAValue "DATE_DELTA"
        }
        return $DATEDELTAValue
    }
    proc staticSet_DATEDELTA {value} {
        variable DATEDELTAValue
        variable DATEDELTASet
        set DATEDELTASet 1
        set DATEDELTAValue $value
    }
    variable DATETYPEValue {}
    variable DATETYPESet 0
    proc staticGet_DATETYPE {} {
        variable DATETYPEValue
        variable DATETYPESet
        if {!$DATETYPESet} {
            set DATETYPESet 1
            set DATETYPEValue "DATE_TYPE"
        }
        return $DATETYPEValue
    }
    proc staticSet_DATETYPE {value} {
        variable DATETYPEValue
        variable DATETYPESet
        set DATETYPESet 1
        set DATETYPEValue $value
    }
    variable TYPELONGValue {}
    variable TYPELONGSet 0
    proc staticGet_TYPELONG {} {
        variable TYPELONGValue
        variable TYPELONGSet
        if {!$TYPELONGSet} {
            set TYPELONGSet 1
            set TYPELONGValue "TYPE_LONG"
        }
        return $TYPELONGValue
    }
    proc staticSet_TYPELONG {value} {
        variable TYPELONGValue
        variable TYPELONGSet
        set TYPELONGSet 1
        set TYPELONGValue $value
    }
    variable TYPECAESARValue {}
    variable TYPECAESARSet 0
    proc staticGet_TYPECAESAR {} {
        variable TYPECAESARValue
        variable TYPECAESARSet
        if {!$TYPECAESARSet} {
            set TYPECAESARSet 1
            set TYPECAESARValue "TYPE_CAESAR"
        }
        return $TYPECAESARValue
    }
    proc staticSet_TYPECAESAR {value} {
        variable TYPECAESARValue
        variable TYPECAESARSet
        set TYPECAESARSet 1
        set TYPECAESARValue $value
    }
    variable TODATEValue {}
    variable TODATESet 0
    proc staticGet_TODATE {} {
        variable TODATEValue
        variable TODATESet
        if {!$TODATESet} {
            set TODATESet 1
            set TODATEValue "TO_DATE"
        }
        return $TODATEValue
    }
    proc staticSet_TODATE {value} {
        variable TODATEValue
        variable TODATESet
        set TODATESet 1
        set TODATEValue $value
    }
    variable FROMHOURValue {}
    variable FROMHOURSet 0
    proc staticGet_FROMHOUR {} {
        variable FROMHOURValue
        variable FROMHOURSet
        if {!$FROMHOURSet} {
            set FROMHOURSet 1
            set FROMHOURValue "FROM_HOUR"
        }
        return $FROMHOURValue
    }
    proc staticSet_FROMHOUR {value} {
        variable FROMHOURValue
        variable FROMHOURSet
        set FROMHOURSet 1
        set FROMHOURValue $value
    }
    variable FROMDAYValue {}
    variable FROMDAYSet 0
    proc staticGet_FROMDAY {} {
        variable FROMDAYValue
        variable FROMDAYSet
        if {!$FROMDAYSet} {
            set FROMDAYSet 1
            set FROMDAYValue "FROM_DAY"
        }
        return $FROMDAYValue
    }
    proc staticSet_FROMDAY {value} {
        variable FROMDAYValue
        variable FROMDAYSet
        set FROMDAYSet 1
        set FROMDAYValue $value
    }
    variable FROMMONTHValue {}
    variable FROMMONTHSet 0
    proc staticGet_FROMMONTH {} {
        variable FROMMONTHValue
        variable FROMMONTHSet
        if {!$FROMMONTHSet} {
            set FROMMONTHSet 1
            set FROMMONTHValue "FROM_MONTH"
        }
        return $FROMMONTHValue
    }
    proc staticSet_FROMMONTH {value} {
        variable FROMMONTHValue
        variable FROMMONTHSet
        set FROMMONTHSet 1
        set FROMMONTHValue $value
    }
    variable FROMYEARValue {}
    variable FROMYEARSet 0
    proc staticGet_FROMYEAR {} {
        variable FROMYEARValue
        variable FROMYEARSet
        if {!$FROMYEARSet} {
            set FROMYEARSet 1
            set FROMYEARValue "FROM_YEAR"
        }
        return $FROMYEARValue
    }
    proc staticSet_FROMYEAR {value} {
        variable FROMYEARValue
        variable FROMYEARSet
        set FROMYEARSet 1
        set FROMYEARValue $value
    }
    variable TOHOURValue {}
    variable TOHOURSet 0
    proc staticGet_TOHOUR {} {
        variable TOHOURValue
        variable TOHOURSet
        if {!$TOHOURSet} {
            set TOHOURSet 1
            set TOHOURValue "TO_HOUR"
        }
        return $TOHOURValue
    }
    proc staticSet_TOHOUR {value} {
        variable TOHOURValue
        variable TOHOURSet
        set TOHOURSet 1
        set TOHOURValue $value
    }
    variable TODAYValue {}
    variable TODAYSet 0
    proc staticGet_TODAY {} {
        variable TODAYValue
        variable TODAYSet
        if {!$TODAYSet} {
            set TODAYSet 1
            set TODAYValue "TO_DAY"
        }
        return $TODAYValue
    }
    proc staticSet_TODAY {value} {
        variable TODAYValue
        variable TODAYSet
        set TODAYSet 1
        set TODAYValue $value
    }
    variable TOMONTHValue {}
    variable TOMONTHSet 0
    proc staticGet_TOMONTH {} {
        variable TOMONTHValue
        variable TOMONTHSet
        if {!$TOMONTHSet} {
            set TOMONTHSet 1
            set TOMONTHValue "TO_MONTH"
        }
        return $TOMONTHValue
    }
    proc staticSet_TOMONTH {value} {
        variable TOMONTHValue
        variable TOMONTHSet
        set TOMONTHSet 1
        set TOMONTHValue $value
    }
    variable TOYEARValue {}
    variable TOYEARSet 0
    proc staticGet_TOYEAR {} {
        variable TOYEARValue
        variable TOYEARSet
        if {!$TOYEARSet} {
            set TOYEARSet 1
            set TOYEARValue "TO_YEAR"
        }
        return $TOYEARValue
    }
    proc staticSet_TOYEAR {value} {
        variable TOYEARValue
        variable TOYEARSet
        set TOYEARSet 1
        set TOYEARValue $value
    }
    variable ORDERHISTORYValue {}
    variable ORDERHISTORYSet 0
    proc staticGet_ORDERHISTORY {} {
        variable ORDERHISTORYValue
        variable ORDERHISTORYSet
        if {!$ORDERHISTORYSet} {
            set ORDERHISTORYSet 1
            set ORDERHISTORYValue "ORDERHISTORY"
        }
        return $ORDERHISTORYValue
    }
    proc staticSet_ORDERHISTORY {value} {
        variable ORDERHISTORYValue
        variable ORDERHISTORYSet
        set ORDERHISTORYSet 1
        set ORDERHISTORYValue $value
    }
    variable SHIPPEDDATEValue {}
    variable SHIPPEDDATESet 0
    proc staticGet_SHIPPEDDATE {} {
        variable SHIPPEDDATEValue
        variable SHIPPEDDATESet
        if {!$SHIPPEDDATESet} {
            set SHIPPEDDATESet 1
            set SHIPPEDDATEValue "ORDERHISTORY_SHIPPED_DATE"
        }
        return $SHIPPEDDATEValue
    }
    proc staticSet_SHIPPEDDATE {value} {
        variable SHIPPEDDATEValue
        variable SHIPPEDDATESet
        set SHIPPEDDATESet 1
        set SHIPPEDDATEValue $value
    }
    variable ORDERDATEValue {}
    variable ORDERDATESet 0
    proc staticGet_ORDERDATE {} {
        variable ORDERDATEValue
        variable ORDERDATESet
        if {!$ORDERDATESet} {
            set ORDERDATESet 1
            set ORDERDATEValue "ORDERHISTORY_ORDER_DATE"
        }
        return $ORDERDATEValue
    }
    proc staticSet_ORDERDATE {value} {
        variable ORDERDATEValue
        variable ORDERDATESet
        set ORDERDATESet 1
        set ORDERDATEValue $value
    }
    variable TRANSDATEValue {}
    variable TRANSDATESet 0
    proc staticGet_TRANSDATE {} {
        variable TRANSDATEValue
        variable TRANSDATESet
        if {!$TRANSDATESet} {
            set TRANSDATESet 1
            set TRANSDATEValue "ORDERHISTORY_TRANS_DATE"
        }
        return $TRANSDATEValue
    }
    proc staticSet_TRANSDATE {value} {
        variable TRANSDATEValue
        variable TRANSDATESet
        set TRANSDATESet 1
        set TRANSDATEValue $value
    }
    variable CANCELDATEValue {}
    variable CANCELDATESet 0
    proc staticGet_CANCELDATE {} {
        variable CANCELDATEValue
        variable CANCELDATESet
        if {!$CANCELDATESet} {
            set CANCELDATESet 1
            set CANCELDATEValue "ORDERHISTORY_CANCEL_DATE"
        }
        return $CANCELDATEValue
    }
    proc staticSet_CANCELDATE {value} {
        variable CANCELDATEValue
        variable CANCELDATESet
        set CANCELDATESet 1
        set CANCELDATEValue $value
    }
    variable SHIPPEDDATEFORMATTEDValue {}
    variable SHIPPEDDATEFORMATTEDSet 0
    proc staticGet_SHIPPEDDATEFORMATTED {} {
        variable SHIPPEDDATEFORMATTEDValue
        variable SHIPPEDDATEFORMATTEDSet
        if {!$SHIPPEDDATEFORMATTEDSet} {
            set SHIPPEDDATEFORMATTEDSet 1
            set SHIPPEDDATEFORMATTEDValue "ORDERHISTORY_SHIPPED_DATE_FORMATTED"
        }
        return $SHIPPEDDATEFORMATTEDValue
    }
    proc staticSet_SHIPPEDDATEFORMATTED {value} {
        variable SHIPPEDDATEFORMATTEDValue
        variable SHIPPEDDATEFORMATTEDSet
        set SHIPPEDDATEFORMATTEDSet 1
        set SHIPPEDDATEFORMATTEDValue $value
    }
    variable ORDERDATEFORMATTEDValue {}
    variable ORDERDATEFORMATTEDSet 0
    proc staticGet_ORDERDATEFORMATTED {} {
        variable ORDERDATEFORMATTEDValue
        variable ORDERDATEFORMATTEDSet
        if {!$ORDERDATEFORMATTEDSet} {
            set ORDERDATEFORMATTEDSet 1
            set ORDERDATEFORMATTEDValue "ORDERHISTORY_ORDER_DATE_FORMATTED"
        }
        return $ORDERDATEFORMATTEDValue
    }
    proc staticSet_ORDERDATEFORMATTED {value} {
        variable ORDERDATEFORMATTEDValue
        variable ORDERDATEFORMATTEDSet
        set ORDERDATEFORMATTEDSet 1
        set ORDERDATEFORMATTEDValue $value
    }
    variable TRANSDATEFORMATTEDValue {}
    variable TRANSDATEFORMATTEDSet 0
    proc staticGet_TRANSDATEFORMATTED {} {
        variable TRANSDATEFORMATTEDValue
        variable TRANSDATEFORMATTEDSet
        if {!$TRANSDATEFORMATTEDSet} {
            set TRANSDATEFORMATTEDSet 1
            set TRANSDATEFORMATTEDValue "ORDERHISTORY_TRANS_DATE_FORMATTED"
        }
        return $TRANSDATEFORMATTEDValue
    }
    proc staticSet_TRANSDATEFORMATTED {value} {
        variable TRANSDATEFORMATTEDValue
        variable TRANSDATEFORMATTEDSet
        set TRANSDATEFORMATTEDSet 1
        set TRANSDATEFORMATTEDValue $value
    }
    variable CANCELDATEFORMATTEDValue {}
    variable CANCELDATEFORMATTEDSet 0
    proc staticGet_CANCELDATEFORMATTED {} {
        variable CANCELDATEFORMATTEDValue
        variable CANCELDATEFORMATTEDSet
        if {!$CANCELDATEFORMATTEDSet} {
            set CANCELDATEFORMATTEDSet 1
            set CANCELDATEFORMATTEDValue "ORDERHISTORY_CANCEL_DATE_FORMATTED"
        }
        return $CANCELDATEFORMATTEDValue
    }
    proc staticSet_CANCELDATEFORMATTED {value} {
        variable CANCELDATEFORMATTEDValue
        variable CANCELDATEFORMATTEDSet
        set CANCELDATEFORMATTEDSet 1
        set CANCELDATEFORMATTEDValue $value
    }
    variable SUBTOTALValue {}
    variable SUBTOTALSet 0
    proc staticGet_SUBTOTAL {} {
        variable SUBTOTALValue
        variable SUBTOTALSet
        if {!$SUBTOTALSet} {
            set SUBTOTALSet 1
            set SUBTOTALValue "ORDERHISTORY_SUB_TOTAL"
        }
        return $SUBTOTALValue
    }
    proc staticSet_SUBTOTAL {value} {
        variable SUBTOTALValue
        variable SUBTOTALSet
        set SUBTOTALSet 1
        set SUBTOTALValue $value
    }
    variable SHIPPINGCOSTValue {}
    variable SHIPPINGCOSTSet 0
    proc staticGet_SHIPPINGCOST {} {
        variable SHIPPINGCOSTValue
        variable SHIPPINGCOSTSet
        if {!$SHIPPINGCOSTSet} {
            set SHIPPINGCOSTSet 1
            set SHIPPINGCOSTValue "ORDERHISTORY_SHIPPING_COST"
        }
        return $SHIPPINGCOSTValue
    }
    proc staticSet_SHIPPINGCOST {value} {
        variable SHIPPINGCOSTValue
        variable SHIPPINGCOSTSet
        set SHIPPINGCOSTSet 1
        set SHIPPINGCOSTValue $value
    }
    variable TAXValue {}
    variable TAXSet 0
    proc staticGet_TAX {} {
        variable TAXValue
        variable TAXSet
        if {!$TAXSet} {
            set TAXSet 1
            set TAXValue "ORDERHISTORY_TAX"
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
            set TOTALValue "ORDERHISTORY_TOTAL"
        }
        return $TOTALValue
    }
    proc staticSet_TOTAL {value} {
        variable TOTALValue
        variable TOTALSet
        set TOTALSet 1
        set TOTALValue $value
    }
    variable CANCELINFOValue {}
    variable CANCELINFOSet 0
    proc staticGet_CANCELINFO {} {
        variable CANCELINFOValue
        variable CANCELINFOSet
        if {!$CANCELINFOSet} {
            set CANCELINFOSet 1
            set CANCELINFOValue "ORDERHISTORY_CANCEL_INFO"
        }
        return $CANCELINFOValue
    }
    proc staticSet_CANCELINFO {value} {
        variable CANCELINFOValue
        variable CANCELINFOSet
        set CANCELINFOSet 1
        set CANCELINFOValue $value
    }
    variable CANCELTYPEValue {}
    variable CANCELTYPESet 0
    proc staticGet_CANCELTYPE {} {
        variable CANCELTYPEValue
        variable CANCELTYPESet
        if {!$CANCELTYPESet} {
            set CANCELTYPESet 1
            set CANCELTYPEValue "ORDERHISTORY_CANCEL_TYPE"
        }
        return $CANCELTYPEValue
    }
    proc staticSet_CANCELTYPE {value} {
        variable CANCELTYPEValue
        variable CANCELTYPESet
        set CANCELTYPESet 1
        set CANCELTYPEValue $value
    }
    variable STATUSValue {}
    variable STATUSSet 0
    proc staticGet_STATUS {} {
        variable STATUSValue
        variable STATUSSet
        if {!$STATUSSet} {
            set STATUSSet 1
            set STATUSValue "ORDERHISTORY_STATUS"
        }
        return $STATUSValue
    }
    proc staticSet_STATUS {value} {
        variable STATUSValue
        variable STATUSSet
        set STATUSSet 1
        set STATUSValue $value
    }
    variable PREPROCESSINGNAMEValue {}
    variable PREPROCESSINGNAMESet 0
    proc staticGet_PREPROCESSINGNAME {} {
        variable PREPROCESSINGNAMEValue
        variable PREPROCESSINGNAMESet
        if {!$PREPROCESSINGNAMESet} {
            set PREPROCESSINGNAMESet 1
            set PREPROCESSINGNAMEValue "PREPROCESSING"
        }
        return $PREPROCESSINGNAMEValue
    }
    proc staticSet_PREPROCESSINGNAME {value} {
        variable PREPROCESSINGNAMEValue
        variable PREPROCESSINGNAMESet
        set PREPROCESSINGNAMESet 1
        set PREPROCESSINGNAMEValue $value
    }
    variable PROCESSINGNAMEValue {}
    variable PROCESSINGNAMESet 0
    proc staticGet_PROCESSINGNAME {} {
        variable PROCESSINGNAMEValue
        variable PROCESSINGNAMESet
        if {!$PROCESSINGNAMESet} {
            set PROCESSINGNAMESet 1
            set PROCESSINGNAMEValue "PROCESSING"
        }
        return $PROCESSINGNAMEValue
    }
    proc staticSet_PROCESSINGNAME {value} {
        variable PROCESSINGNAMEValue
        variable PROCESSINGNAMESet
        set PROCESSINGNAMESet 1
        set PROCESSINGNAMEValue $value
    }
    variable CANCELLEDNAMEValue {}
    variable CANCELLEDNAMESet 0
    proc staticGet_CANCELLEDNAME {} {
        variable CANCELLEDNAMEValue
        variable CANCELLEDNAMESet
        if {!$CANCELLEDNAMESet} {
            set CANCELLEDNAMESet 1
            set CANCELLEDNAMEValue "CANCELLED"
        }
        return $CANCELLEDNAMEValue
    }
    proc staticSet_CANCELLEDNAME {value} {
        variable CANCELLEDNAMEValue
        variable CANCELLEDNAMESet
        set CANCELLEDNAMESet 1
        set CANCELLEDNAMEValue $value
    }
    variable PARTIALLYSHIPPEDNAMEValue {}
    variable PARTIALLYSHIPPEDNAMESet 0
    proc staticGet_PARTIALLYSHIPPEDNAME {} {
        variable PARTIALLYSHIPPEDNAMEValue
        variable PARTIALLYSHIPPEDNAMESet
        if {!$PARTIALLYSHIPPEDNAMESet} {
            set PARTIALLYSHIPPEDNAMESet 1
            set PARTIALLYSHIPPEDNAMEValue "PARTIALLYSHIPPED"
        }
        return $PARTIALLYSHIPPEDNAMEValue
    }
    proc staticSet_PARTIALLYSHIPPEDNAME {value} {
        variable PARTIALLYSHIPPEDNAMEValue
        variable PARTIALLYSHIPPEDNAMESet
        set PARTIALLYSHIPPEDNAMESet 1
        set PARTIALLYSHIPPEDNAMEValue $value
    }
    variable SHIPPEDNAMEValue {}
    variable SHIPPEDNAMESet 0
    proc staticGet_SHIPPEDNAME {} {
        variable SHIPPEDNAMEValue
        variable SHIPPEDNAMESet
        if {!$SHIPPEDNAMESet} {
            set SHIPPEDNAMESet 1
            set SHIPPEDNAMEValue "SHIPPED"
        }
        return $SHIPPEDNAMEValue
    }
    proc staticSet_SHIPPEDNAME {value} {
        variable SHIPPEDNAMEValue
        variable SHIPPEDNAMESet
        set SHIPPEDNAMESet 1
        set SHIPPEDNAMEValue $value
    }
    variable PREPROCESSINGValue {}
    variable PREPROCESSINGSet 0
    proc staticGet_PREPROCESSING {} {
        variable PREPROCESSINGValue
        variable PREPROCESSINGSet
        if {!$PREPROCESSINGSet} {
            set PREPROCESSINGSet 1
            set PREPROCESSINGValue "Order Preprocessing"
        }
        return $PREPROCESSINGValue
    }
    proc staticSet_PREPROCESSING {value} {
        variable PREPROCESSINGValue
        variable PREPROCESSINGSet
        set PREPROCESSINGSet 1
        set PREPROCESSINGValue $value
    }
    variable PROCESSINGValue {}
    variable PROCESSINGSet 0
    proc staticGet_PROCESSING {} {
        variable PROCESSINGValue
        variable PROCESSINGSet
        if {!$PROCESSINGSet} {
            set PROCESSINGSet 1
            set PROCESSINGValue "Order Processing"
        }
        return $PROCESSINGValue
    }
    proc staticSet_PROCESSING {value} {
        variable PROCESSINGValue
        variable PROCESSINGSet
        set PROCESSINGSet 1
        set PROCESSINGValue $value
    }
    variable CANCELLEDValue {}
    variable CANCELLEDSet 0
    proc staticGet_CANCELLED {} {
        variable CANCELLEDValue
        variable CANCELLEDSet
        if {!$CANCELLEDSet} {
            set CANCELLEDSet 1
            set CANCELLEDValue "Order Cancelled"
        }
        return $CANCELLEDValue
    }
    proc staticSet_CANCELLED {value} {
        variable CANCELLEDValue
        variable CANCELLEDSet
        set CANCELLEDSet 1
        set CANCELLEDValue $value
    }
    variable PARTIALLYSHIPPEDValue {}
    variable PARTIALLYSHIPPEDSet 0
    proc staticGet_PARTIALLYSHIPPED {} {
        variable PARTIALLYSHIPPEDValue
        variable PARTIALLYSHIPPEDSet
        if {!$PARTIALLYSHIPPEDSet} {
            set PARTIALLYSHIPPEDSet 1
            set PARTIALLYSHIPPEDValue "Order Partially Shipped"
        }
        return $PARTIALLYSHIPPEDValue
    }
    proc staticSet_PARTIALLYSHIPPED {value} {
        variable PARTIALLYSHIPPEDValue
        variable PARTIALLYSHIPPEDSet
        set PARTIALLYSHIPPEDSet 1
        set PARTIALLYSHIPPEDValue $value
    }
    variable SHIPPEDValue {}
    variable SHIPPEDSet 0
    proc staticGet_SHIPPED {} {
        variable SHIPPEDValue
        variable SHIPPEDSet
        if {!$SHIPPEDSet} {
            set SHIPPEDSet 1
            set SHIPPEDValue "Order Shipped"
        }
        return $SHIPPEDValue
    }
    proc staticSet_SHIPPED {value} {
        variable SHIPPEDValue
        variable SHIPPEDSet
        set SHIPPEDSet 1
        set SHIPPEDValue $value
    }
    variable SETSTATUSValue {}
    variable SETSTATUSSet 0
    proc staticGet_SETSTATUS {} {
        variable SETSTATUSValue
        variable SETSTATUSSet
        if {!$SETSTATUSSet} {
            set SETSTATUSSet 1
            set SETSTATUSValue "Set Status"
        }
        return $SETSTATUSValue
    }
    proc staticSet_SETSTATUS {value} {
        variable SETSTATUSValue
        variable SETSTATUSSet
        set SETSTATUSSet 1
        set SETSTATUSValue $value
    }
}


