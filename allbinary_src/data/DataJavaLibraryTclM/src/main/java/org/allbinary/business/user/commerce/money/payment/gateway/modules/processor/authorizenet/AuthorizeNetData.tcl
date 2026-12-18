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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet

if {[info object isa class ::AuthorizeNetData]} {
    oo::define ::AuthorizeNetData superclass ::JObject
} else {
oo::class create ::AuthorizeNetData {
    superclass ::JObject
}
}

oo::define ::AuthorizeNetData {
    method initDefaults_AuthorizeNetData {} {
    }
    method initFields_AuthorizeNetData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.AuthorizeNetData} ::AuthorizeNetData

namespace eval ::AuthorizeNetData {
    variable X_LOGINValue {}
    variable X_LOGINSet 0
    proc staticGet_X_LOGIN {} {
        variable X_LOGINValue
        variable X_LOGINSet
        if {!$X_LOGINSet} {
            set X_LOGINSet 1
            set X_LOGINValue "x_login"
        }
        return $X_LOGINValue
    }
    proc staticSet_X_LOGIN {value} {
        variable X_LOGINValue
        variable X_LOGINSet
        set X_LOGINSet 1
        set X_LOGINValue $value
    }
    variable X_TRAN_KEYValue {}
    variable X_TRAN_KEYSet 0
    proc staticGet_X_TRAN_KEY {} {
        variable X_TRAN_KEYValue
        variable X_TRAN_KEYSet
        if {!$X_TRAN_KEYSet} {
            set X_TRAN_KEYSet 1
            set X_TRAN_KEYValue "x_tran_key"
        }
        return $X_TRAN_KEYValue
    }
    proc staticSet_X_TRAN_KEY {value} {
        variable X_TRAN_KEYValue
        variable X_TRAN_KEYSet
        set X_TRAN_KEYSet 1
        set X_TRAN_KEYValue $value
    }
    variable X_VERSIONValue {}
    variable X_VERSIONSet 0
    proc staticGet_X_VERSION {} {
        variable X_VERSIONValue
        variable X_VERSIONSet
        if {!$X_VERSIONSet} {
            set X_VERSIONSet 1
            set X_VERSIONValue "x_version"
        }
        return $X_VERSIONValue
    }
    proc staticSet_X_VERSION {value} {
        variable X_VERSIONValue
        variable X_VERSIONSet
        set X_VERSIONSet 1
        set X_VERSIONValue $value
    }
    variable X_TEST_REQUESTValue {}
    variable X_TEST_REQUESTSet 0
    proc staticGet_X_TEST_REQUEST {} {
        variable X_TEST_REQUESTValue
        variable X_TEST_REQUESTSet
        if {!$X_TEST_REQUESTSet} {
            set X_TEST_REQUESTSet 1
            set X_TEST_REQUESTValue "x_test_request"
        }
        return $X_TEST_REQUESTValue
    }
    proc staticSet_X_TEST_REQUEST {value} {
        variable X_TEST_REQUESTValue
        variable X_TEST_REQUESTSet
        set X_TEST_REQUESTSet 1
        set X_TEST_REQUESTValue $value
    }
    variable X_RELAY_RESPONSEValue {}
    variable X_RELAY_RESPONSESet 0
    proc staticGet_X_RELAY_RESPONSE {} {
        variable X_RELAY_RESPONSEValue
        variable X_RELAY_RESPONSESet
        if {!$X_RELAY_RESPONSESet} {
            set X_RELAY_RESPONSESet 1
            set X_RELAY_RESPONSEValue "x_relay_response"
        }
        return $X_RELAY_RESPONSEValue
    }
    proc staticSet_X_RELAY_RESPONSE {value} {
        variable X_RELAY_RESPONSEValue
        variable X_RELAY_RESPONSESet
        set X_RELAY_RESPONSESet 1
        set X_RELAY_RESPONSEValue $value
    }
    variable X_DUPLICATE_WINDOWValue {}
    variable X_DUPLICATE_WINDOWSet 0
    proc staticGet_X_DUPLICATE_WINDOW {} {
        variable X_DUPLICATE_WINDOWValue
        variable X_DUPLICATE_WINDOWSet
        if {!$X_DUPLICATE_WINDOWSet} {
            set X_DUPLICATE_WINDOWSet 1
            set X_DUPLICATE_WINDOWValue "x_duplicate_window"
        }
        return $X_DUPLICATE_WINDOWValue
    }
    proc staticSet_X_DUPLICATE_WINDOW {value} {
        variable X_DUPLICATE_WINDOWValue
        variable X_DUPLICATE_WINDOWSet
        set X_DUPLICATE_WINDOWSet 1
        set X_DUPLICATE_WINDOWValue $value
    }
    variable X_FIRST_NAMEValue {}
    variable X_FIRST_NAMESet 0
    proc staticGet_X_FIRST_NAME {} {
        variable X_FIRST_NAMEValue
        variable X_FIRST_NAMESet
        if {!$X_FIRST_NAMESet} {
            set X_FIRST_NAMESet 1
            set X_FIRST_NAMEValue "x_first_name"
        }
        return $X_FIRST_NAMEValue
    }
    proc staticSet_X_FIRST_NAME {value} {
        variable X_FIRST_NAMEValue
        variable X_FIRST_NAMESet
        set X_FIRST_NAMESet 1
        set X_FIRST_NAMEValue $value
    }
    variable X_LAST_NAMEValue {}
    variable X_LAST_NAMESet 0
    proc staticGet_X_LAST_NAME {} {
        variable X_LAST_NAMEValue
        variable X_LAST_NAMESet
        if {!$X_LAST_NAMESet} {
            set X_LAST_NAMESet 1
            set X_LAST_NAMEValue "x_last_name"
        }
        return $X_LAST_NAMEValue
    }
    proc staticSet_X_LAST_NAME {value} {
        variable X_LAST_NAMEValue
        variable X_LAST_NAMESet
        set X_LAST_NAMESet 1
        set X_LAST_NAMEValue $value
    }
    variable X_COMPANYValue {}
    variable X_COMPANYSet 0
    proc staticGet_X_COMPANY {} {
        variable X_COMPANYValue
        variable X_COMPANYSet
        if {!$X_COMPANYSet} {
            set X_COMPANYSet 1
            set X_COMPANYValue "x_company"
        }
        return $X_COMPANYValue
    }
    proc staticSet_X_COMPANY {value} {
        variable X_COMPANYValue
        variable X_COMPANYSet
        set X_COMPANYSet 1
        set X_COMPANYValue $value
    }
    variable X_ADDRESSValue {}
    variable X_ADDRESSSet 0
    proc staticGet_X_ADDRESS {} {
        variable X_ADDRESSValue
        variable X_ADDRESSSet
        if {!$X_ADDRESSSet} {
            set X_ADDRESSSet 1
            set X_ADDRESSValue "x_address"
        }
        return $X_ADDRESSValue
    }
    proc staticSet_X_ADDRESS {value} {
        variable X_ADDRESSValue
        variable X_ADDRESSSet
        set X_ADDRESSSet 1
        set X_ADDRESSValue $value
    }
    variable X_CITYValue {}
    variable X_CITYSet 0
    proc staticGet_X_CITY {} {
        variable X_CITYValue
        variable X_CITYSet
        if {!$X_CITYSet} {
            set X_CITYSet 1
            set X_CITYValue "x_city"
        }
        return $X_CITYValue
    }
    proc staticSet_X_CITY {value} {
        variable X_CITYValue
        variable X_CITYSet
        set X_CITYSet 1
        set X_CITYValue $value
    }
    variable X_STATEValue {}
    variable X_STATESet 0
    proc staticGet_X_STATE {} {
        variable X_STATEValue
        variable X_STATESet
        if {!$X_STATESet} {
            set X_STATESet 1
            set X_STATEValue "x_state"
        }
        return $X_STATEValue
    }
    proc staticSet_X_STATE {value} {
        variable X_STATEValue
        variable X_STATESet
        set X_STATESet 1
        set X_STATEValue $value
    }
    variable X_ZIPValue {}
    variable X_ZIPSet 0
    proc staticGet_X_ZIP {} {
        variable X_ZIPValue
        variable X_ZIPSet
        if {!$X_ZIPSet} {
            set X_ZIPSet 1
            set X_ZIPValue "x_zip"
        }
        return $X_ZIPValue
    }
    proc staticSet_X_ZIP {value} {
        variable X_ZIPValue
        variable X_ZIPSet
        set X_ZIPSet 1
        set X_ZIPValue $value
    }
    variable X_COUNTRYValue {}
    variable X_COUNTRYSet 0
    proc staticGet_X_COUNTRY {} {
        variable X_COUNTRYValue
        variable X_COUNTRYSet
        if {!$X_COUNTRYSet} {
            set X_COUNTRYSet 1
            set X_COUNTRYValue "x_country"
        }
        return $X_COUNTRYValue
    }
    proc staticSet_X_COUNTRY {value} {
        variable X_COUNTRYValue
        variable X_COUNTRYSet
        set X_COUNTRYSet 1
        set X_COUNTRYValue $value
    }
    variable X_PHONEValue {}
    variable X_PHONESet 0
    proc staticGet_X_PHONE {} {
        variable X_PHONEValue
        variable X_PHONESet
        if {!$X_PHONESet} {
            set X_PHONESet 1
            set X_PHONEValue "x_phone"
        }
        return $X_PHONEValue
    }
    proc staticSet_X_PHONE {value} {
        variable X_PHONEValue
        variable X_PHONESet
        set X_PHONESet 1
        set X_PHONEValue $value
    }
    variable X_FAXValue {}
    variable X_FAXSet 0
    proc staticGet_X_FAX {} {
        variable X_FAXValue
        variable X_FAXSet
        if {!$X_FAXSet} {
            set X_FAXSet 1
            set X_FAXValue "x_fax"
        }
        return $X_FAXValue
    }
    proc staticSet_X_FAX {value} {
        variable X_FAXValue
        variable X_FAXSet
        set X_FAXSet 1
        set X_FAXValue $value
    }
    variable X_CUST_IDValue {}
    variable X_CUST_IDSet 0
    proc staticGet_X_CUST_ID {} {
        variable X_CUST_IDValue
        variable X_CUST_IDSet
        if {!$X_CUST_IDSet} {
            set X_CUST_IDSet 1
            set X_CUST_IDValue "x_cust_id"
        }
        return $X_CUST_IDValue
    }
    proc staticSet_X_CUST_ID {value} {
        variable X_CUST_IDValue
        variable X_CUST_IDSet
        set X_CUST_IDSet 1
        set X_CUST_IDValue $value
    }
    variable X_CUSTOMER_IPValue {}
    variable X_CUSTOMER_IPSet 0
    proc staticGet_X_CUSTOMER_IP {} {
        variable X_CUSTOMER_IPValue
        variable X_CUSTOMER_IPSet
        if {!$X_CUSTOMER_IPSet} {
            set X_CUSTOMER_IPSet 1
            set X_CUSTOMER_IPValue "x_customer_ip"
        }
        return $X_CUSTOMER_IPValue
    }
    proc staticSet_X_CUSTOMER_IP {value} {
        variable X_CUSTOMER_IPValue
        variable X_CUSTOMER_IPSet
        set X_CUSTOMER_IPSet 1
        set X_CUSTOMER_IPValue $value
    }
    variable X_CUSTOMER_TAX_IDValue {}
    variable X_CUSTOMER_TAX_IDSet 0
    proc staticGet_X_CUSTOMER_TAX_ID {} {
        variable X_CUSTOMER_TAX_IDValue
        variable X_CUSTOMER_TAX_IDSet
        if {!$X_CUSTOMER_TAX_IDSet} {
            set X_CUSTOMER_TAX_IDSet 1
            set X_CUSTOMER_TAX_IDValue "x_customer_tax_id"
        }
        return $X_CUSTOMER_TAX_IDValue
    }
    proc staticSet_X_CUSTOMER_TAX_ID {value} {
        variable X_CUSTOMER_TAX_IDValue
        variable X_CUSTOMER_TAX_IDSet
        set X_CUSTOMER_TAX_IDSet 1
        set X_CUSTOMER_TAX_IDValue $value
    }
    variable X_EMAIL_CUSTOMERValue {}
    variable X_EMAIL_CUSTOMERSet 0
    proc staticGet_X_EMAIL_CUSTOMER {} {
        variable X_EMAIL_CUSTOMERValue
        variable X_EMAIL_CUSTOMERSet
        if {!$X_EMAIL_CUSTOMERSet} {
            set X_EMAIL_CUSTOMERSet 1
            set X_EMAIL_CUSTOMERValue "x_email_customer"
        }
        return $X_EMAIL_CUSTOMERValue
    }
    proc staticSet_X_EMAIL_CUSTOMER {value} {
        variable X_EMAIL_CUSTOMERValue
        variable X_EMAIL_CUSTOMERSet
        set X_EMAIL_CUSTOMERSet 1
        set X_EMAIL_CUSTOMERValue $value
    }
    variable X_EMAILValue {}
    variable X_EMAILSet 0
    proc staticGet_X_EMAIL {} {
        variable X_EMAILValue
        variable X_EMAILSet
        if {!$X_EMAILSet} {
            set X_EMAILSet 1
            set X_EMAILValue "x_email"
        }
        return $X_EMAILValue
    }
    proc staticSet_X_EMAIL {value} {
        variable X_EMAILValue
        variable X_EMAILSet
        set X_EMAILSet 1
        set X_EMAILValue $value
    }
    variable X_EMAIL_MERCHANTValue {}
    variable X_EMAIL_MERCHANTSet 0
    proc staticGet_X_EMAIL_MERCHANT {} {
        variable X_EMAIL_MERCHANTValue
        variable X_EMAIL_MERCHANTSet
        if {!$X_EMAIL_MERCHANTSet} {
            set X_EMAIL_MERCHANTSet 1
            set X_EMAIL_MERCHANTValue "x_email_merchant"
        }
        return $X_EMAIL_MERCHANTValue
    }
    proc staticSet_X_EMAIL_MERCHANT {value} {
        variable X_EMAIL_MERCHANTValue
        variable X_EMAIL_MERCHANTSet
        set X_EMAIL_MERCHANTSet 1
        set X_EMAIL_MERCHANTValue $value
    }
    variable X_INVOICE_NUMValue {}
    variable X_INVOICE_NUMSet 0
    proc staticGet_X_INVOICE_NUM {} {
        variable X_INVOICE_NUMValue
        variable X_INVOICE_NUMSet
        if {!$X_INVOICE_NUMSet} {
            set X_INVOICE_NUMSet 1
            set X_INVOICE_NUMValue "x_invoice_num"
        }
        return $X_INVOICE_NUMValue
    }
    proc staticSet_X_INVOICE_NUM {value} {
        variable X_INVOICE_NUMValue
        variable X_INVOICE_NUMSet
        set X_INVOICE_NUMSet 1
        set X_INVOICE_NUMValue $value
    }
    variable X_DESCRIPTIONValue {}
    variable X_DESCRIPTIONSet 0
    proc staticGet_X_DESCRIPTION {} {
        variable X_DESCRIPTIONValue
        variable X_DESCRIPTIONSet
        if {!$X_DESCRIPTIONSet} {
            set X_DESCRIPTIONSet 1
            set X_DESCRIPTIONValue "x_description"
        }
        return $X_DESCRIPTIONValue
    }
    proc staticSet_X_DESCRIPTION {value} {
        variable X_DESCRIPTIONValue
        variable X_DESCRIPTIONSet
        set X_DESCRIPTIONSet 1
        set X_DESCRIPTIONValue $value
    }
    variable X_SHIP_TO_FIRST_NAMEValue {}
    variable X_SHIP_TO_FIRST_NAMESet 0
    proc staticGet_X_SHIP_TO_FIRST_NAME {} {
        variable X_SHIP_TO_FIRST_NAMEValue
        variable X_SHIP_TO_FIRST_NAMESet
        if {!$X_SHIP_TO_FIRST_NAMESet} {
            set X_SHIP_TO_FIRST_NAMESet 1
            set X_SHIP_TO_FIRST_NAMEValue "x_ship_to_first_name"
        }
        return $X_SHIP_TO_FIRST_NAMEValue
    }
    proc staticSet_X_SHIP_TO_FIRST_NAME {value} {
        variable X_SHIP_TO_FIRST_NAMEValue
        variable X_SHIP_TO_FIRST_NAMESet
        set X_SHIP_TO_FIRST_NAMESet 1
        set X_SHIP_TO_FIRST_NAMEValue $value
    }
    variable X_SHIP_TO_LAST_NAMEValue {}
    variable X_SHIP_TO_LAST_NAMESet 0
    proc staticGet_X_SHIP_TO_LAST_NAME {} {
        variable X_SHIP_TO_LAST_NAMEValue
        variable X_SHIP_TO_LAST_NAMESet
        if {!$X_SHIP_TO_LAST_NAMESet} {
            set X_SHIP_TO_LAST_NAMESet 1
            set X_SHIP_TO_LAST_NAMEValue "x_ship_to_last_name"
        }
        return $X_SHIP_TO_LAST_NAMEValue
    }
    proc staticSet_X_SHIP_TO_LAST_NAME {value} {
        variable X_SHIP_TO_LAST_NAMEValue
        variable X_SHIP_TO_LAST_NAMESet
        set X_SHIP_TO_LAST_NAMESet 1
        set X_SHIP_TO_LAST_NAMEValue $value
    }
    variable X_SHIP_TO_COMPANYValue {}
    variable X_SHIP_TO_COMPANYSet 0
    proc staticGet_X_SHIP_TO_COMPANY {} {
        variable X_SHIP_TO_COMPANYValue
        variable X_SHIP_TO_COMPANYSet
        if {!$X_SHIP_TO_COMPANYSet} {
            set X_SHIP_TO_COMPANYSet 1
            set X_SHIP_TO_COMPANYValue "x_ship_to_company"
        }
        return $X_SHIP_TO_COMPANYValue
    }
    proc staticSet_X_SHIP_TO_COMPANY {value} {
        variable X_SHIP_TO_COMPANYValue
        variable X_SHIP_TO_COMPANYSet
        set X_SHIP_TO_COMPANYSet 1
        set X_SHIP_TO_COMPANYValue $value
    }
    variable X_SHIP_TO_ADDRESSValue {}
    variable X_SHIP_TO_ADDRESSSet 0
    proc staticGet_X_SHIP_TO_ADDRESS {} {
        variable X_SHIP_TO_ADDRESSValue
        variable X_SHIP_TO_ADDRESSSet
        if {!$X_SHIP_TO_ADDRESSSet} {
            set X_SHIP_TO_ADDRESSSet 1
            set X_SHIP_TO_ADDRESSValue "x_ship_to_address"
        }
        return $X_SHIP_TO_ADDRESSValue
    }
    proc staticSet_X_SHIP_TO_ADDRESS {value} {
        variable X_SHIP_TO_ADDRESSValue
        variable X_SHIP_TO_ADDRESSSet
        set X_SHIP_TO_ADDRESSSet 1
        set X_SHIP_TO_ADDRESSValue $value
    }
    variable X_SHIP_TO_CITYValue {}
    variable X_SHIP_TO_CITYSet 0
    proc staticGet_X_SHIP_TO_CITY {} {
        variable X_SHIP_TO_CITYValue
        variable X_SHIP_TO_CITYSet
        if {!$X_SHIP_TO_CITYSet} {
            set X_SHIP_TO_CITYSet 1
            set X_SHIP_TO_CITYValue "x_ship_to_city"
        }
        return $X_SHIP_TO_CITYValue
    }
    proc staticSet_X_SHIP_TO_CITY {value} {
        variable X_SHIP_TO_CITYValue
        variable X_SHIP_TO_CITYSet
        set X_SHIP_TO_CITYSet 1
        set X_SHIP_TO_CITYValue $value
    }
    variable X_SHIP_TO_STATEValue {}
    variable X_SHIP_TO_STATESet 0
    proc staticGet_X_SHIP_TO_STATE {} {
        variable X_SHIP_TO_STATEValue
        variable X_SHIP_TO_STATESet
        if {!$X_SHIP_TO_STATESet} {
            set X_SHIP_TO_STATESet 1
            set X_SHIP_TO_STATEValue "x_ship_to_state"
        }
        return $X_SHIP_TO_STATEValue
    }
    proc staticSet_X_SHIP_TO_STATE {value} {
        variable X_SHIP_TO_STATEValue
        variable X_SHIP_TO_STATESet
        set X_SHIP_TO_STATESet 1
        set X_SHIP_TO_STATEValue $value
    }
    variable X_SHIP_TO_ZIPValue {}
    variable X_SHIP_TO_ZIPSet 0
    proc staticGet_X_SHIP_TO_ZIP {} {
        variable X_SHIP_TO_ZIPValue
        variable X_SHIP_TO_ZIPSet
        if {!$X_SHIP_TO_ZIPSet} {
            set X_SHIP_TO_ZIPSet 1
            set X_SHIP_TO_ZIPValue "x_ship_to_zip"
        }
        return $X_SHIP_TO_ZIPValue
    }
    proc staticSet_X_SHIP_TO_ZIP {value} {
        variable X_SHIP_TO_ZIPValue
        variable X_SHIP_TO_ZIPSet
        set X_SHIP_TO_ZIPSet 1
        set X_SHIP_TO_ZIPValue $value
    }
    variable X_SHIP_TO_COUNTRYValue {}
    variable X_SHIP_TO_COUNTRYSet 0
    proc staticGet_X_SHIP_TO_COUNTRY {} {
        variable X_SHIP_TO_COUNTRYValue
        variable X_SHIP_TO_COUNTRYSet
        if {!$X_SHIP_TO_COUNTRYSet} {
            set X_SHIP_TO_COUNTRYSet 1
            set X_SHIP_TO_COUNTRYValue "x_ship_to_country"
        }
        return $X_SHIP_TO_COUNTRYValue
    }
    proc staticSet_X_SHIP_TO_COUNTRY {value} {
        variable X_SHIP_TO_COUNTRYValue
        variable X_SHIP_TO_COUNTRYSet
        set X_SHIP_TO_COUNTRYSet 1
        set X_SHIP_TO_COUNTRYValue $value
    }
    variable X_AMOUNTValue {}
    variable X_AMOUNTSet 0
    proc staticGet_X_AMOUNT {} {
        variable X_AMOUNTValue
        variable X_AMOUNTSet
        if {!$X_AMOUNTSet} {
            set X_AMOUNTSet 1
            set X_AMOUNTValue "x_amount"
        }
        return $X_AMOUNTValue
    }
    proc staticSet_X_AMOUNT {value} {
        variable X_AMOUNTValue
        variable X_AMOUNTSet
        set X_AMOUNTSet 1
        set X_AMOUNTValue $value
    }
    variable X_CURRENCY_CODEValue {}
    variable X_CURRENCY_CODESet 0
    proc staticGet_X_CURRENCY_CODE {} {
        variable X_CURRENCY_CODEValue
        variable X_CURRENCY_CODESet
        if {!$X_CURRENCY_CODESet} {
            set X_CURRENCY_CODESet 1
            set X_CURRENCY_CODEValue "x_currency_code"
        }
        return $X_CURRENCY_CODEValue
    }
    proc staticSet_X_CURRENCY_CODE {value} {
        variable X_CURRENCY_CODEValue
        variable X_CURRENCY_CODESet
        set X_CURRENCY_CODESet 1
        set X_CURRENCY_CODEValue $value
    }
    variable X_METHODValue {}
    variable X_METHODSet 0
    proc staticGet_X_METHOD {} {
        variable X_METHODValue
        variable X_METHODSet
        if {!$X_METHODSet} {
            set X_METHODSet 1
            set X_METHODValue "x_method"
        }
        return $X_METHODValue
    }
    proc staticSet_X_METHOD {value} {
        variable X_METHODValue
        variable X_METHODSet
        set X_METHODSet 1
        set X_METHODValue $value
    }
    variable X_TYPEValue {}
    variable X_TYPESet 0
    proc staticGet_X_TYPE {} {
        variable X_TYPEValue
        variable X_TYPESet
        if {!$X_TYPESet} {
            set X_TYPESet 1
            set X_TYPEValue "x_type"
        }
        return $X_TYPEValue
    }
    proc staticSet_X_TYPE {value} {
        variable X_TYPEValue
        variable X_TYPESet
        set X_TYPESet 1
        set X_TYPEValue $value
    }
    variable X_RECURRING_BILLINGValue {}
    variable X_RECURRING_BILLINGSet 0
    proc staticGet_X_RECURRING_BILLING {} {
        variable X_RECURRING_BILLINGValue
        variable X_RECURRING_BILLINGSet
        if {!$X_RECURRING_BILLINGSet} {
            set X_RECURRING_BILLINGSet 1
            set X_RECURRING_BILLINGValue "x_recurring_billing"
        }
        return $X_RECURRING_BILLINGValue
    }
    proc staticSet_X_RECURRING_BILLING {value} {
        variable X_RECURRING_BILLINGValue
        variable X_RECURRING_BILLINGSet
        set X_RECURRING_BILLINGSet 1
        set X_RECURRING_BILLINGValue $value
    }
    variable X_BANK_ABA_CODEValue {}
    variable X_BANK_ABA_CODESet 0
    proc staticGet_X_BANK_ABA_CODE {} {
        variable X_BANK_ABA_CODEValue
        variable X_BANK_ABA_CODESet
        if {!$X_BANK_ABA_CODESet} {
            set X_BANK_ABA_CODESet 1
            set X_BANK_ABA_CODEValue "x_bank_aba_code"
        }
        return $X_BANK_ABA_CODEValue
    }
    proc staticSet_X_BANK_ABA_CODE {value} {
        variable X_BANK_ABA_CODEValue
        variable X_BANK_ABA_CODESet
        set X_BANK_ABA_CODESet 1
        set X_BANK_ABA_CODEValue $value
    }
    variable X_BANK_ACCT_NUMValue {}
    variable X_BANK_ACCT_NUMSet 0
    proc staticGet_X_BANK_ACCT_NUM {} {
        variable X_BANK_ACCT_NUMValue
        variable X_BANK_ACCT_NUMSet
        if {!$X_BANK_ACCT_NUMSet} {
            set X_BANK_ACCT_NUMSet 1
            set X_BANK_ACCT_NUMValue "x_bank_acct_num"
        }
        return $X_BANK_ACCT_NUMValue
    }
    proc staticSet_X_BANK_ACCT_NUM {value} {
        variable X_BANK_ACCT_NUMValue
        variable X_BANK_ACCT_NUMSet
        set X_BANK_ACCT_NUMSet 1
        set X_BANK_ACCT_NUMValue $value
    }
    variable X_BANK_ACCT_TYPEValue {}
    variable X_BANK_ACCT_TYPESet 0
    proc staticGet_X_BANK_ACCT_TYPE {} {
        variable X_BANK_ACCT_TYPEValue
        variable X_BANK_ACCT_TYPESet
        if {!$X_BANK_ACCT_TYPESet} {
            set X_BANK_ACCT_TYPESet 1
            set X_BANK_ACCT_TYPEValue "x_bank_acct_type"
        }
        return $X_BANK_ACCT_TYPEValue
    }
    proc staticSet_X_BANK_ACCT_TYPE {value} {
        variable X_BANK_ACCT_TYPEValue
        variable X_BANK_ACCT_TYPESet
        set X_BANK_ACCT_TYPESet 1
        set X_BANK_ACCT_TYPEValue $value
    }
    variable X_BANK_NAMEValue {}
    variable X_BANK_NAMESet 0
    proc staticGet_X_BANK_NAME {} {
        variable X_BANK_NAMEValue
        variable X_BANK_NAMESet
        if {!$X_BANK_NAMESet} {
            set X_BANK_NAMESet 1
            set X_BANK_NAMEValue "x_bank_name"
        }
        return $X_BANK_NAMEValue
    }
    proc staticSet_X_BANK_NAME {value} {
        variable X_BANK_NAMEValue
        variable X_BANK_NAMESet
        set X_BANK_NAMESet 1
        set X_BANK_NAMEValue $value
    }
    variable X_BANK_ACCT_NAMEValue {}
    variable X_BANK_ACCT_NAMESet 0
    proc staticGet_X_BANK_ACCT_NAME {} {
        variable X_BANK_ACCT_NAMEValue
        variable X_BANK_ACCT_NAMESet
        if {!$X_BANK_ACCT_NAMESet} {
            set X_BANK_ACCT_NAMESet 1
            set X_BANK_ACCT_NAMEValue "x_bank_acct_name"
        }
        return $X_BANK_ACCT_NAMEValue
    }
    proc staticSet_X_BANK_ACCT_NAME {value} {
        variable X_BANK_ACCT_NAMEValue
        variable X_BANK_ACCT_NAMESet
        set X_BANK_ACCT_NAMESet 1
        set X_BANK_ACCT_NAMEValue $value
    }
    variable X_ECHECK_TYPEValue {}
    variable X_ECHECK_TYPESet 0
    proc staticGet_X_ECHECK_TYPE {} {
        variable X_ECHECK_TYPEValue
        variable X_ECHECK_TYPESet
        if {!$X_ECHECK_TYPESet} {
            set X_ECHECK_TYPESet 1
            set X_ECHECK_TYPEValue "x_echeck_type"
        }
        return $X_ECHECK_TYPEValue
    }
    proc staticSet_X_ECHECK_TYPE {value} {
        variable X_ECHECK_TYPEValue
        variable X_ECHECK_TYPESet
        set X_ECHECK_TYPESet 1
        set X_ECHECK_TYPEValue $value
    }
    variable X_CARD_NUMValue {}
    variable X_CARD_NUMSet 0
    proc staticGet_X_CARD_NUM {} {
        variable X_CARD_NUMValue
        variable X_CARD_NUMSet
        if {!$X_CARD_NUMSet} {
            set X_CARD_NUMSet 1
            set X_CARD_NUMValue "x_card_num"
        }
        return $X_CARD_NUMValue
    }
    proc staticSet_X_CARD_NUM {value} {
        variable X_CARD_NUMValue
        variable X_CARD_NUMSet
        set X_CARD_NUMSet 1
        set X_CARD_NUMValue $value
    }
    variable X_EXP_DATEValue {}
    variable X_EXP_DATESet 0
    proc staticGet_X_EXP_DATE {} {
        variable X_EXP_DATEValue
        variable X_EXP_DATESet
        if {!$X_EXP_DATESet} {
            set X_EXP_DATESet 1
            set X_EXP_DATEValue "x_exp_date"
        }
        return $X_EXP_DATEValue
    }
    proc staticSet_X_EXP_DATE {value} {
        variable X_EXP_DATEValue
        variable X_EXP_DATESet
        set X_EXP_DATESet 1
        set X_EXP_DATEValue $value
    }
    variable X_CARD_CODEValue {}
    variable X_CARD_CODESet 0
    proc staticGet_X_CARD_CODE {} {
        variable X_CARD_CODEValue
        variable X_CARD_CODESet
        if {!$X_CARD_CODESet} {
            set X_CARD_CODESet 1
            set X_CARD_CODEValue "x_card_code"
        }
        return $X_CARD_CODEValue
    }
    proc staticSet_X_CARD_CODE {value} {
        variable X_CARD_CODEValue
        variable X_CARD_CODESet
        set X_CARD_CODESet 1
        set X_CARD_CODEValue $value
    }
    variable X_TRANS_IDValue {}
    variable X_TRANS_IDSet 0
    proc staticGet_X_TRANS_ID {} {
        variable X_TRANS_IDValue
        variable X_TRANS_IDSet
        if {!$X_TRANS_IDSet} {
            set X_TRANS_IDSet 1
            set X_TRANS_IDValue "x_trans_id"
        }
        return $X_TRANS_IDValue
    }
    proc staticSet_X_TRANS_ID {value} {
        variable X_TRANS_IDValue
        variable X_TRANS_IDSet
        set X_TRANS_IDSet 1
        set X_TRANS_IDValue $value
    }
    variable X_AUTH_CODEValue {}
    variable X_AUTH_CODESet 0
    proc staticGet_X_AUTH_CODE {} {
        variable X_AUTH_CODEValue
        variable X_AUTH_CODESet
        if {!$X_AUTH_CODESet} {
            set X_AUTH_CODESet 1
            set X_AUTH_CODEValue "x_auth_code"
        }
        return $X_AUTH_CODEValue
    }
    proc staticSet_X_AUTH_CODE {value} {
        variable X_AUTH_CODEValue
        variable X_AUTH_CODESet
        set X_AUTH_CODESet 1
        set X_AUTH_CODEValue $value
    }
    variable X_PO_NUMValue {}
    variable X_PO_NUMSet 0
    proc staticGet_X_PO_NUM {} {
        variable X_PO_NUMValue
        variable X_PO_NUMSet
        if {!$X_PO_NUMSet} {
            set X_PO_NUMSet 1
            set X_PO_NUMValue "x_po_num"
        }
        return $X_PO_NUMValue
    }
    proc staticSet_X_PO_NUM {value} {
        variable X_PO_NUMValue
        variable X_PO_NUMSet
        set X_PO_NUMSet 1
        set X_PO_NUMValue $value
    }
    variable X_TAXValue {}
    variable X_TAXSet 0
    proc staticGet_X_TAX {} {
        variable X_TAXValue
        variable X_TAXSet
        if {!$X_TAXSet} {
            set X_TAXSet 1
            set X_TAXValue "x_tax"
        }
        return $X_TAXValue
    }
    proc staticSet_X_TAX {value} {
        variable X_TAXValue
        variable X_TAXSet
        set X_TAXSet 1
        set X_TAXValue $value
    }
    variable X_TAX_EXEMPTValue {}
    variable X_TAX_EXEMPTSet 0
    proc staticGet_X_TAX_EXEMPT {} {
        variable X_TAX_EXEMPTValue
        variable X_TAX_EXEMPTSet
        if {!$X_TAX_EXEMPTSet} {
            set X_TAX_EXEMPTSet 1
            set X_TAX_EXEMPTValue "x_tax_exempt"
        }
        return $X_TAX_EXEMPTValue
    }
    proc staticSet_X_TAX_EXEMPT {value} {
        variable X_TAX_EXEMPTValue
        variable X_TAX_EXEMPTSet
        set X_TAX_EXEMPTSet 1
        set X_TAX_EXEMPTValue $value
    }
    variable X_FREIGHTValue {}
    variable X_FREIGHTSet 0
    proc staticGet_X_FREIGHT {} {
        variable X_FREIGHTValue
        variable X_FREIGHTSet
        if {!$X_FREIGHTSet} {
            set X_FREIGHTSet 1
            set X_FREIGHTValue "x_freight"
        }
        return $X_FREIGHTValue
    }
    proc staticSet_X_FREIGHT {value} {
        variable X_FREIGHTValue
        variable X_FREIGHTSet
        set X_FREIGHTSet 1
        set X_FREIGHTValue $value
    }
    variable X_DUTYValue {}
    variable X_DUTYSet 0
    proc staticGet_X_DUTY {} {
        variable X_DUTYValue
        variable X_DUTYSet
        if {!$X_DUTYSet} {
            set X_DUTYSet 1
            set X_DUTYValue "x_duty"
        }
        return $X_DUTYValue
    }
    proc staticSet_X_DUTY {value} {
        variable X_DUTYValue
        variable X_DUTYSet
        set X_DUTYSet 1
        set X_DUTYValue $value
    }
}


