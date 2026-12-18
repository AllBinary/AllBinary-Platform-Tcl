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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo

if {[info object isa class ::EchoPaymentGatewayData]} {
    oo::define ::EchoPaymentGatewayData superclass ::JObject
} else {
oo::class create ::EchoPaymentGatewayData {
    superclass ::JObject
}
}

oo::define ::EchoPaymentGatewayData {
    method initDefaults_EchoPaymentGatewayData {} {
    }
    method initFields_EchoPaymentGatewayData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.EchoPaymentGatewayData} ::EchoPaymentGatewayData

namespace eval ::EchoPaymentGatewayData {
    variable TRANSACTION_TYPEValue {}
    variable TRANSACTION_TYPESet 0
    proc staticGet_TRANSACTION_TYPE {} {
        variable TRANSACTION_TYPEValue
        variable TRANSACTION_TYPESet
        if {!$TRANSACTION_TYPESet} {
            set TRANSACTION_TYPESet 1
            set TRANSACTION_TYPEValue "transaction_type"
        }
        return $TRANSACTION_TYPEValue
    }
    proc staticSet_TRANSACTION_TYPE {value} {
        variable TRANSACTION_TYPEValue
        variable TRANSACTION_TYPESet
        set TRANSACTION_TYPESet 1
        set TRANSACTION_TYPEValue $value
    }
    variable MERCHANT_ECHO_IDValue {}
    variable MERCHANT_ECHO_IDSet 0
    proc staticGet_MERCHANT_ECHO_ID {} {
        variable MERCHANT_ECHO_IDValue
        variable MERCHANT_ECHO_IDSet
        if {!$MERCHANT_ECHO_IDSet} {
            set MERCHANT_ECHO_IDSet 1
            set MERCHANT_ECHO_IDValue "merchant_echo_id"
        }
        return $MERCHANT_ECHO_IDValue
    }
    proc staticSet_MERCHANT_ECHO_ID {value} {
        variable MERCHANT_ECHO_IDValue
        variable MERCHANT_ECHO_IDSet
        set MERCHANT_ECHO_IDSet 1
        set MERCHANT_ECHO_IDValue $value
    }
    variable ORDER_TYPEValue {}
    variable ORDER_TYPESet 0
    proc staticGet_ORDER_TYPE {} {
        variable ORDER_TYPEValue
        variable ORDER_TYPESet
        if {!$ORDER_TYPESet} {
            set ORDER_TYPESet 1
            set ORDER_TYPEValue "order_type"
        }
        return $ORDER_TYPEValue
    }
    proc staticSet_ORDER_TYPE {value} {
        variable ORDER_TYPEValue
        variable ORDER_TYPESet
        set ORDER_TYPESet 1
        set ORDER_TYPEValue $value
    }
    variable MERCHANT_PINValue {}
    variable MERCHANT_PINSet 0
    proc staticGet_MERCHANT_PIN {} {
        variable MERCHANT_PINValue
        variable MERCHANT_PINSet
        if {!$MERCHANT_PINSet} {
            set MERCHANT_PINSet 1
            set MERCHANT_PINValue "merchant_pin"
        }
        return $MERCHANT_PINValue
    }
    proc staticSet_MERCHANT_PIN {value} {
        variable MERCHANT_PINValue
        variable MERCHANT_PINSet
        set MERCHANT_PINSet 1
        set MERCHANT_PINValue $value
    }
    variable ISP_ECHO_IDValue {}
    variable ISP_ECHO_IDSet 0
    proc staticGet_ISP_ECHO_ID {} {
        variable ISP_ECHO_IDValue
        variable ISP_ECHO_IDSet
        if {!$ISP_ECHO_IDSet} {
            set ISP_ECHO_IDSet 1
            set ISP_ECHO_IDValue "isp_echo_id"
        }
        return $ISP_ECHO_IDValue
    }
    proc staticSet_ISP_ECHO_ID {value} {
        variable ISP_ECHO_IDValue
        variable ISP_ECHO_IDSet
        set ISP_ECHO_IDSet 1
        set ISP_ECHO_IDValue $value
    }
    variable ISP_PINValue {}
    variable ISP_PINSet 0
    proc staticGet_ISP_PIN {} {
        variable ISP_PINValue
        variable ISP_PINSet
        if {!$ISP_PINSet} {
            set ISP_PINSet 1
            set ISP_PINValue "isp_pin"
        }
        return $ISP_PINValue
    }
    proc staticSet_ISP_PIN {value} {
        variable ISP_PINValue
        variable ISP_PINSet
        set ISP_PINSet 1
        set ISP_PINValue $value
    }
    variable BILLING_IP_ADDRESSValue {}
    variable BILLING_IP_ADDRESSSet 0
    proc staticGet_BILLING_IP_ADDRESS {} {
        variable BILLING_IP_ADDRESSValue
        variable BILLING_IP_ADDRESSSet
        if {!$BILLING_IP_ADDRESSSet} {
            set BILLING_IP_ADDRESSSet 1
            set BILLING_IP_ADDRESSValue "billing_ip_address"
        }
        return $BILLING_IP_ADDRESSValue
    }
    proc staticSet_BILLING_IP_ADDRESS {value} {
        variable BILLING_IP_ADDRESSValue
        variable BILLING_IP_ADDRESSSet
        set BILLING_IP_ADDRESSSet 1
        set BILLING_IP_ADDRESSValue $value
    }
    variable MERCHANT_EMAILValue {}
    variable MERCHANT_EMAILSet 0
    proc staticGet_MERCHANT_EMAIL {} {
        variable MERCHANT_EMAILValue
        variable MERCHANT_EMAILSet
        if {!$MERCHANT_EMAILSet} {
            set MERCHANT_EMAILSet 1
            set MERCHANT_EMAILValue "merchant_email"
        }
        return $MERCHANT_EMAILValue
    }
    proc staticSet_MERCHANT_EMAIL {value} {
        variable MERCHANT_EMAILValue
        variable MERCHANT_EMAILSet
        set MERCHANT_EMAILSet 1
        set MERCHANT_EMAILValue $value
    }
    variable AUTHORIZATIONValue {}
    variable AUTHORIZATIONSet 0
    proc staticGet_AUTHORIZATION {} {
        variable AUTHORIZATIONValue
        variable AUTHORIZATIONSet
        if {!$AUTHORIZATIONSet} {
            set AUTHORIZATIONSet 1
            set AUTHORIZATIONValue "authorization"
        }
        return $AUTHORIZATIONValue
    }
    proc staticSet_AUTHORIZATION {value} {
        variable AUTHORIZATIONValue
        variable AUTHORIZATIONSet
        set AUTHORIZATIONSet 1
        set AUTHORIZATIONValue $value
    }
    variable BILLING_PREFIXValue {}
    variable BILLING_PREFIXSet 0
    proc staticGet_BILLING_PREFIX {} {
        variable BILLING_PREFIXValue
        variable BILLING_PREFIXSet
        if {!$BILLING_PREFIXSet} {
            set BILLING_PREFIXSet 1
            set BILLING_PREFIXValue "billing_prefix"
        }
        return $BILLING_PREFIXValue
    }
    proc staticSet_BILLING_PREFIX {value} {
        variable BILLING_PREFIXValue
        variable BILLING_PREFIXSet
        set BILLING_PREFIXSet 1
        set BILLING_PREFIXValue $value
    }
    variable BILLING_NAMEValue {}
    variable BILLING_NAMESet 0
    proc staticGet_BILLING_NAME {} {
        variable BILLING_NAMEValue
        variable BILLING_NAMESet
        if {!$BILLING_NAMESet} {
            set BILLING_NAMESet 1
            set BILLING_NAMEValue "billing_name"
        }
        return $BILLING_NAMEValue
    }
    proc staticSet_BILLING_NAME {value} {
        variable BILLING_NAMEValue
        variable BILLING_NAMESet
        set BILLING_NAMESet 1
        set BILLING_NAMEValue $value
    }
    variable BILLING_FIRST_NAMEValue {}
    variable BILLING_FIRST_NAMESet 0
    proc staticGet_BILLING_FIRST_NAME {} {
        variable BILLING_FIRST_NAMEValue
        variable BILLING_FIRST_NAMESet
        if {!$BILLING_FIRST_NAMESet} {
            set BILLING_FIRST_NAMESet 1
            set BILLING_FIRST_NAMEValue "billing_first_name"
        }
        return $BILLING_FIRST_NAMEValue
    }
    proc staticSet_BILLING_FIRST_NAME {value} {
        variable BILLING_FIRST_NAMEValue
        variable BILLING_FIRST_NAMESet
        set BILLING_FIRST_NAMESet 1
        set BILLING_FIRST_NAMEValue $value
    }
    variable BILLING_LAST_NAMEValue {}
    variable BILLING_LAST_NAMESet 0
    proc staticGet_BILLING_LAST_NAME {} {
        variable BILLING_LAST_NAMEValue
        variable BILLING_LAST_NAMESet
        if {!$BILLING_LAST_NAMESet} {
            set BILLING_LAST_NAMESet 1
            set BILLING_LAST_NAMEValue "billing_last_name"
        }
        return $BILLING_LAST_NAMEValue
    }
    proc staticSet_BILLING_LAST_NAME {value} {
        variable BILLING_LAST_NAMEValue
        variable BILLING_LAST_NAMESet
        set BILLING_LAST_NAMESet 1
        set BILLING_LAST_NAMEValue $value
    }
    variable BILLING_COMPANY_NAMEValue {}
    variable BILLING_COMPANY_NAMESet 0
    proc staticGet_BILLING_COMPANY_NAME {} {
        variable BILLING_COMPANY_NAMEValue
        variable BILLING_COMPANY_NAMESet
        if {!$BILLING_COMPANY_NAMESet} {
            set BILLING_COMPANY_NAMESet 1
            set BILLING_COMPANY_NAMEValue "billing_company_name"
        }
        return $BILLING_COMPANY_NAMEValue
    }
    proc staticSet_BILLING_COMPANY_NAME {value} {
        variable BILLING_COMPANY_NAMEValue
        variable BILLING_COMPANY_NAMESet
        set BILLING_COMPANY_NAMESet 1
        set BILLING_COMPANY_NAMEValue $value
    }
    variable BILLING_ADDRESS1Value {}
    variable BILLING_ADDRESS1Set 0
    proc staticGet_BILLING_ADDRESS1 {} {
        variable BILLING_ADDRESS1Value
        variable BILLING_ADDRESS1Set
        if {!$BILLING_ADDRESS1Set} {
            set BILLING_ADDRESS1Set 1
            set BILLING_ADDRESS1Value "billing_address1"
        }
        return $BILLING_ADDRESS1Value
    }
    proc staticSet_BILLING_ADDRESS1 {value} {
        variable BILLING_ADDRESS1Value
        variable BILLING_ADDRESS1Set
        set BILLING_ADDRESS1Set 1
        set BILLING_ADDRESS1Value $value
    }
    variable BILLING_ADDRESS2Value {}
    variable BILLING_ADDRESS2Set 0
    proc staticGet_BILLING_ADDRESS2 {} {
        variable BILLING_ADDRESS2Value
        variable BILLING_ADDRESS2Set
        if {!$BILLING_ADDRESS2Set} {
            set BILLING_ADDRESS2Set 1
            set BILLING_ADDRESS2Value "billing_address2"
        }
        return $BILLING_ADDRESS2Value
    }
    proc staticSet_BILLING_ADDRESS2 {value} {
        variable BILLING_ADDRESS2Value
        variable BILLING_ADDRESS2Set
        set BILLING_ADDRESS2Set 1
        set BILLING_ADDRESS2Value $value
    }
    variable BILLING_CITYValue {}
    variable BILLING_CITYSet 0
    proc staticGet_BILLING_CITY {} {
        variable BILLING_CITYValue
        variable BILLING_CITYSet
        if {!$BILLING_CITYSet} {
            set BILLING_CITYSet 1
            set BILLING_CITYValue "billing_city"
        }
        return $BILLING_CITYValue
    }
    proc staticSet_BILLING_CITY {value} {
        variable BILLING_CITYValue
        variable BILLING_CITYSet
        set BILLING_CITYSet 1
        set BILLING_CITYValue $value
    }
    variable BILLING_STATEValue {}
    variable BILLING_STATESet 0
    proc staticGet_BILLING_STATE {} {
        variable BILLING_STATEValue
        variable BILLING_STATESet
        if {!$BILLING_STATESet} {
            set BILLING_STATESet 1
            set BILLING_STATEValue "billing_state"
        }
        return $BILLING_STATEValue
    }
    proc staticSet_BILLING_STATE {value} {
        variable BILLING_STATEValue
        variable BILLING_STATESet
        set BILLING_STATESet 1
        set BILLING_STATEValue $value
    }
    variable BILLING_ZIPValue {}
    variable BILLING_ZIPSet 0
    proc staticGet_BILLING_ZIP {} {
        variable BILLING_ZIPValue
        variable BILLING_ZIPSet
        if {!$BILLING_ZIPSet} {
            set BILLING_ZIPSet 1
            set BILLING_ZIPValue "billing_zip"
        }
        return $BILLING_ZIPValue
    }
    proc staticSet_BILLING_ZIP {value} {
        variable BILLING_ZIPValue
        variable BILLING_ZIPSet
        set BILLING_ZIPSet 1
        set BILLING_ZIPValue $value
    }
    variable BILLING_COUNTRYValue {}
    variable BILLING_COUNTRYSet 0
    proc staticGet_BILLING_COUNTRY {} {
        variable BILLING_COUNTRYValue
        variable BILLING_COUNTRYSet
        if {!$BILLING_COUNTRYSet} {
            set BILLING_COUNTRYSet 1
            set BILLING_COUNTRYValue "billing_country"
        }
        return $BILLING_COUNTRYValue
    }
    proc staticSet_BILLING_COUNTRY {value} {
        variable BILLING_COUNTRYValue
        variable BILLING_COUNTRYSet
        set BILLING_COUNTRYSet 1
        set BILLING_COUNTRYValue $value
    }
    variable BILLING_PHONEValue {}
    variable BILLING_PHONESet 0
    proc staticGet_BILLING_PHONE {} {
        variable BILLING_PHONEValue
        variable BILLING_PHONESet
        if {!$BILLING_PHONESet} {
            set BILLING_PHONESet 1
            set BILLING_PHONEValue "billing_phone"
        }
        return $BILLING_PHONEValue
    }
    proc staticSet_BILLING_PHONE {value} {
        variable BILLING_PHONEValue
        variable BILLING_PHONESet
        set BILLING_PHONESet 1
        set BILLING_PHONEValue $value
    }
    variable BILLING_FAXValue {}
    variable BILLING_FAXSet 0
    proc staticGet_BILLING_FAX {} {
        variable BILLING_FAXValue
        variable BILLING_FAXSet
        if {!$BILLING_FAXSet} {
            set BILLING_FAXSet 1
            set BILLING_FAXValue "billing_fax"
        }
        return $BILLING_FAXValue
    }
    proc staticSet_BILLING_FAX {value} {
        variable BILLING_FAXValue
        variable BILLING_FAXSet
        set BILLING_FAXSet 1
        set BILLING_FAXValue $value
    }
    variable BILLING_EMAILValue {}
    variable BILLING_EMAILSet 0
    proc staticGet_BILLING_EMAIL {} {
        variable BILLING_EMAILValue
        variable BILLING_EMAILSet
        if {!$BILLING_EMAILSet} {
            set BILLING_EMAILSet 1
            set BILLING_EMAILValue "billing_email"
        }
        return $BILLING_EMAILValue
    }
    proc staticSet_BILLING_EMAIL {value} {
        variable BILLING_EMAILValue
        variable BILLING_EMAILSet
        set BILLING_EMAILSet 1
        set BILLING_EMAILValue $value
    }
    variable CC_NUMBERValue {}
    variable CC_NUMBERSet 0
    proc staticGet_CC_NUMBER {} {
        variable CC_NUMBERValue
        variable CC_NUMBERSet
        if {!$CC_NUMBERSet} {
            set CC_NUMBERSet 1
            set CC_NUMBERValue "cc_number"
        }
        return $CC_NUMBERValue
    }
    proc staticSet_CC_NUMBER {value} {
        variable CC_NUMBERValue
        variable CC_NUMBERSet
        set CC_NUMBERSet 1
        set CC_NUMBERValue $value
    }
    variable CCEXP_MONTHValue {}
    variable CCEXP_MONTHSet 0
    proc staticGet_CCEXP_MONTH {} {
        variable CCEXP_MONTHValue
        variable CCEXP_MONTHSet
        if {!$CCEXP_MONTHSet} {
            set CCEXP_MONTHSet 1
            set CCEXP_MONTHValue "ccexp_month"
        }
        return $CCEXP_MONTHValue
    }
    proc staticSet_CCEXP_MONTH {value} {
        variable CCEXP_MONTHValue
        variable CCEXP_MONTHSet
        set CCEXP_MONTHSet 1
        set CCEXP_MONTHValue $value
    }
    variable CCEXP_YEARValue {}
    variable CCEXP_YEARSet 0
    proc staticGet_CCEXP_YEAR {} {
        variable CCEXP_YEARValue
        variable CCEXP_YEARSet
        if {!$CCEXP_YEARSet} {
            set CCEXP_YEARSet 1
            set CCEXP_YEARValue "ccexp_year"
        }
        return $CCEXP_YEARValue
    }
    proc staticSet_CCEXP_YEAR {value} {
        variable CCEXP_YEARValue
        variable CCEXP_YEARSet
        set CCEXP_YEARSet 1
        set CCEXP_YEARValue $value
    }
    variable CNP_RECURRINGValue {}
    variable CNP_RECURRINGSet 0
    proc staticGet_CNP_RECURRING {} {
        variable CNP_RECURRINGValue
        variable CNP_RECURRINGSet
        if {!$CNP_RECURRINGSet} {
            set CNP_RECURRINGSet 1
            set CNP_RECURRINGValue "cnp_recurring"
        }
        return $CNP_RECURRINGValue
    }
    proc staticSet_CNP_RECURRING {value} {
        variable CNP_RECURRINGValue
        variable CNP_RECURRINGSet
        set CNP_RECURRINGSet 1
        set CNP_RECURRINGValue $value
    }
    variable cnp_securityValue {}
    variable cnp_securitySet 0
    proc staticGet_cnp_security {} {
        variable cnp_securityValue
        variable cnp_securitySet
        if {!$cnp_securitySet} {
            set cnp_securitySet 1
            set cnp_securityValue "cnp_security"
        }
        return $cnp_securityValue
    }
    proc staticSet_cnp_security {value} {
        variable cnp_securityValue
        variable cnp_securitySet
        set cnp_securitySet 1
        set cnp_securityValue $value
    }
    variable COUNTERValue {}
    variable COUNTERSet 0
    proc staticGet_COUNTER {} {
        variable COUNTERValue
        variable COUNTERSet
        if {!$COUNTERSet} {
            set COUNTERSet 1
            set COUNTERValue "counter"
        }
        return $COUNTERValue
    }
    proc staticSet_COUNTER {value} {
        variable COUNTERValue
        variable COUNTERSet
        set COUNTERSet 1
        set COUNTERValue $value
    }
    variable DEBUGValue {}
    variable DEBUGSet 0
    proc staticGet_DEBUG {} {
        variable DEBUGValue
        variable DEBUGSet
        if {!$DEBUGSet} {
            set DEBUGSet 1
            set DEBUGValue "debug"
        }
        return $DEBUGValue
    }
    proc staticSet_DEBUG {value} {
        variable DEBUGValue
        variable DEBUGSet
        set DEBUGSet 1
        set DEBUGValue $value
    }
    variable EC_ACCOUNTValue {}
    variable EC_ACCOUNTSet 0
    proc staticGet_EC_ACCOUNT {} {
        variable EC_ACCOUNTValue
        variable EC_ACCOUNTSet
        if {!$EC_ACCOUNTSet} {
            set EC_ACCOUNTSet 1
            set EC_ACCOUNTValue "ec_account"
        }
        return $EC_ACCOUNTValue
    }
    proc staticSet_EC_ACCOUNT {value} {
        variable EC_ACCOUNTValue
        variable EC_ACCOUNTSet
        set EC_ACCOUNTSet 1
        set EC_ACCOUNTValue $value
    }
    variable EC_ACCOUNT_TYPEValue {}
    variable EC_ACCOUNT_TYPESet 0
    proc staticGet_EC_ACCOUNT_TYPE {} {
        variable EC_ACCOUNT_TYPEValue
        variable EC_ACCOUNT_TYPESet
        if {!$EC_ACCOUNT_TYPESet} {
            set EC_ACCOUNT_TYPESet 1
            set EC_ACCOUNT_TYPEValue "ec_account_type"
        }
        return $EC_ACCOUNT_TYPEValue
    }
    proc staticSet_EC_ACCOUNT_TYPE {value} {
        variable EC_ACCOUNT_TYPEValue
        variable EC_ACCOUNT_TYPESet
        set EC_ACCOUNT_TYPESet 1
        set EC_ACCOUNT_TYPEValue $value
    }
    variable EC_ADDRESS1Value {}
    variable EC_ADDRESS1Set 0
    proc staticGet_EC_ADDRESS1 {} {
        variable EC_ADDRESS1Value
        variable EC_ADDRESS1Set
        if {!$EC_ADDRESS1Set} {
            set EC_ADDRESS1Set 1
            set EC_ADDRESS1Value "ec_address1"
        }
        return $EC_ADDRESS1Value
    }
    proc staticSet_EC_ADDRESS1 {value} {
        variable EC_ADDRESS1Value
        variable EC_ADDRESS1Set
        set EC_ADDRESS1Set 1
        set EC_ADDRESS1Value $value
    }
    variable EC_ADDRESS2Value {}
    variable EC_ADDRESS2Set 0
    proc staticGet_EC_ADDRESS2 {} {
        variable EC_ADDRESS2Value
        variable EC_ADDRESS2Set
        if {!$EC_ADDRESS2Set} {
            set EC_ADDRESS2Set 1
            set EC_ADDRESS2Value "ec_address2"
        }
        return $EC_ADDRESS2Value
    }
    proc staticSet_EC_ADDRESS2 {value} {
        variable EC_ADDRESS2Value
        variable EC_ADDRESS2Set
        set EC_ADDRESS2Set 1
        set EC_ADDRESS2Value $value
    }
    variable EC_BANK_NAMEValue {}
    variable EC_BANK_NAMESet 0
    proc staticGet_EC_BANK_NAME {} {
        variable EC_BANK_NAMEValue
        variable EC_BANK_NAMESet
        if {!$EC_BANK_NAMESet} {
            set EC_BANK_NAMESet 1
            set EC_BANK_NAMEValue "ec_bank_name"
        }
        return $EC_BANK_NAMEValue
    }
    proc staticSet_EC_BANK_NAME {value} {
        variable EC_BANK_NAMEValue
        variable EC_BANK_NAMESet
        set EC_BANK_NAMESet 1
        set EC_BANK_NAMEValue $value
    }
    variable EC_CITYValue {}
    variable EC_CITYSet 0
    proc staticGet_EC_CITY {} {
        variable EC_CITYValue
        variable EC_CITYSet
        if {!$EC_CITYSet} {
            set EC_CITYSet 1
            set EC_CITYValue "ec_city"
        }
        return $EC_CITYValue
    }
    proc staticSet_EC_CITY {value} {
        variable EC_CITYValue
        variable EC_CITYSet
        set EC_CITYSet 1
        set EC_CITYValue $value
    }
    variable EC_EMAILValue {}
    variable EC_EMAILSet 0
    proc staticGet_EC_EMAIL {} {
        variable EC_EMAILValue
        variable EC_EMAILSet
        if {!$EC_EMAILSet} {
            set EC_EMAILSet 1
            set EC_EMAILValue "ec_email"
        }
        return $EC_EMAILValue
    }
    proc staticSet_EC_EMAIL {value} {
        variable EC_EMAILValue
        variable EC_EMAILSet
        set EC_EMAILSet 1
        set EC_EMAILValue $value
    }
    variable EC_FIRST_NAMEValue {}
    variable EC_FIRST_NAMESet 0
    proc staticGet_EC_FIRST_NAME {} {
        variable EC_FIRST_NAMEValue
        variable EC_FIRST_NAMESet
        if {!$EC_FIRST_NAMESet} {
            set EC_FIRST_NAMESet 1
            set EC_FIRST_NAMEValue "ec_first_name"
        }
        return $EC_FIRST_NAMEValue
    }
    proc staticSet_EC_FIRST_NAME {value} {
        variable EC_FIRST_NAMEValue
        variable EC_FIRST_NAMESet
        set EC_FIRST_NAMESet 1
        set EC_FIRST_NAMEValue $value
    }
    variable EC_ID_COUNTRYValue {}
    variable EC_ID_COUNTRYSet 0
    proc staticGet_EC_ID_COUNTRY {} {
        variable EC_ID_COUNTRYValue
        variable EC_ID_COUNTRYSet
        if {!$EC_ID_COUNTRYSet} {
            set EC_ID_COUNTRYSet 1
            set EC_ID_COUNTRYValue "ec_id_country"
        }
        return $EC_ID_COUNTRYValue
    }
    proc staticSet_EC_ID_COUNTRY {value} {
        variable EC_ID_COUNTRYValue
        variable EC_ID_COUNTRYSet
        set EC_ID_COUNTRYSet 1
        set EC_ID_COUNTRYValue $value
    }
    variable EC_ID_EXP_MMValue {}
    variable EC_ID_EXP_MMSet 0
    proc staticGet_EC_ID_EXP_MM {} {
        variable EC_ID_EXP_MMValue
        variable EC_ID_EXP_MMSet
        if {!$EC_ID_EXP_MMSet} {
            set EC_ID_EXP_MMSet 1
            set EC_ID_EXP_MMValue "ec_id_exp_mm"
        }
        return $EC_ID_EXP_MMValue
    }
    proc staticSet_EC_ID_EXP_MM {value} {
        variable EC_ID_EXP_MMValue
        variable EC_ID_EXP_MMSet
        set EC_ID_EXP_MMSet 1
        set EC_ID_EXP_MMValue $value
    }
    variable EC_ID_EXP_DDValue {}
    variable EC_ID_EXP_DDSet 0
    proc staticGet_EC_ID_EXP_DD {} {
        variable EC_ID_EXP_DDValue
        variable EC_ID_EXP_DDSet
        if {!$EC_ID_EXP_DDSet} {
            set EC_ID_EXP_DDSet 1
            set EC_ID_EXP_DDValue "ec_id_exp_dd"
        }
        return $EC_ID_EXP_DDValue
    }
    proc staticSet_EC_ID_EXP_DD {value} {
        variable EC_ID_EXP_DDValue
        variable EC_ID_EXP_DDSet
        set EC_ID_EXP_DDSet 1
        set EC_ID_EXP_DDValue $value
    }
    variable EC_ID_EXP_YYValue {}
    variable EC_ID_EXP_YYSet 0
    proc staticGet_EC_ID_EXP_YY {} {
        variable EC_ID_EXP_YYValue
        variable EC_ID_EXP_YYSet
        if {!$EC_ID_EXP_YYSet} {
            set EC_ID_EXP_YYSet 1
            set EC_ID_EXP_YYValue "ec_id_exp_yy"
        }
        return $EC_ID_EXP_YYValue
    }
    proc staticSet_EC_ID_EXP_YY {value} {
        variable EC_ID_EXP_YYValue
        variable EC_ID_EXP_YYSet
        set EC_ID_EXP_YYSet 1
        set EC_ID_EXP_YYValue $value
    }
    variable EC_ID_NUMBERValue {}
    variable EC_ID_NUMBERSet 0
    proc staticGet_EC_ID_NUMBER {} {
        variable EC_ID_NUMBERValue
        variable EC_ID_NUMBERSet
        if {!$EC_ID_NUMBERSet} {
            set EC_ID_NUMBERSet 1
            set EC_ID_NUMBERValue "ec_id_number"
        }
        return $EC_ID_NUMBERValue
    }
    proc staticSet_EC_ID_NUMBER {value} {
        variable EC_ID_NUMBERValue
        variable EC_ID_NUMBERSet
        set EC_ID_NUMBERSet 1
        set EC_ID_NUMBERValue $value
    }
    variable EC_ID_STATEValue {}
    variable EC_ID_STATESet 0
    proc staticGet_EC_ID_STATE {} {
        variable EC_ID_STATEValue
        variable EC_ID_STATESet
        if {!$EC_ID_STATESet} {
            set EC_ID_STATESet 1
            set EC_ID_STATEValue "ec_id_state"
        }
        return $EC_ID_STATEValue
    }
    proc staticSet_EC_ID_STATE {value} {
        variable EC_ID_STATEValue
        variable EC_ID_STATESet
        set EC_ID_STATESet 1
        set EC_ID_STATEValue $value
    }
    variable EC_ID_TYPEValue {}
    variable EC_ID_TYPESet 0
    proc staticGet_EC_ID_TYPE {} {
        variable EC_ID_TYPEValue
        variable EC_ID_TYPESet
        if {!$EC_ID_TYPESet} {
            set EC_ID_TYPESet 1
            set EC_ID_TYPEValue "ec_id_type"
        }
        return $EC_ID_TYPEValue
    }
    proc staticSet_EC_ID_TYPE {value} {
        variable EC_ID_TYPEValue
        variable EC_ID_TYPESet
        set EC_ID_TYPESet 1
        set EC_ID_TYPEValue $value
    }
    variable EC_LAST_NAMEValue {}
    variable EC_LAST_NAMESet 0
    proc staticGet_EC_LAST_NAME {} {
        variable EC_LAST_NAMEValue
        variable EC_LAST_NAMESet
        if {!$EC_LAST_NAMESet} {
            set EC_LAST_NAMESet 1
            set EC_LAST_NAMEValue "ec_last_name"
        }
        return $EC_LAST_NAMEValue
    }
    proc staticSet_EC_LAST_NAME {value} {
        variable EC_LAST_NAMEValue
        variable EC_LAST_NAMESet
        set EC_LAST_NAMESet 1
        set EC_LAST_NAMEValue $value
    }
    variable EC_BUSINESS_NAMEValue {}
    variable EC_BUSINESS_NAMESet 0
    proc staticGet_EC_BUSINESS_NAME {} {
        variable EC_BUSINESS_NAMEValue
        variable EC_BUSINESS_NAMESet
        if {!$EC_BUSINESS_NAMESet} {
            set EC_BUSINESS_NAMESet 1
            set EC_BUSINESS_NAMEValue "ec_BUSINESS_NAME"
        }
        return $EC_BUSINESS_NAMEValue
    }
    proc staticSet_EC_BUSINESS_NAME {value} {
        variable EC_BUSINESS_NAMEValue
        variable EC_BUSINESS_NAMESet
        set EC_BUSINESS_NAMESet 1
        set EC_BUSINESS_NAMEValue $value
    }
    variable EC_LICENSE_NUMBERValue {}
    variable EC_LICENSE_NUMBERSet 0
    proc staticGet_EC_LICENSE_NUMBER {} {
        variable EC_LICENSE_NUMBERValue
        variable EC_LICENSE_NUMBERSet
        if {!$EC_LICENSE_NUMBERSet} {
            set EC_LICENSE_NUMBERSet 1
            set EC_LICENSE_NUMBERValue "ec_LICENSE_NUMBER"
        }
        return $EC_LICENSE_NUMBERValue
    }
    proc staticSet_EC_LICENSE_NUMBER {value} {
        variable EC_LICENSE_NUMBERValue
        variable EC_LICENSE_NUMBERSet
        set EC_LICENSE_NUMBERSet 1
        set EC_LICENSE_NUMBERValue $value
    }
    variable EC_LICENSE_STATEValue {}
    variable EC_LICENSE_STATESet 0
    proc staticGet_EC_LICENSE_STATE {} {
        variable EC_LICENSE_STATEValue
        variable EC_LICENSE_STATESet
        if {!$EC_LICENSE_STATESet} {
            set EC_LICENSE_STATESet 1
            set EC_LICENSE_STATEValue "ec_LICENSE_STATE"
        }
        return $EC_LICENSE_STATEValue
    }
    proc staticSet_EC_LICENSE_STATE {value} {
        variable EC_LICENSE_STATEValue
        variable EC_LICENSE_STATESet
        set EC_LICENSE_STATESet 1
        set EC_LICENSE_STATEValue $value
    }
    variable EC_MERCHANT_REFValue {}
    variable EC_MERCHANT_REFSet 0
    proc staticGet_EC_MERCHANT_REF {} {
        variable EC_MERCHANT_REFValue
        variable EC_MERCHANT_REFSet
        if {!$EC_MERCHANT_REFSet} {
            set EC_MERCHANT_REFSet 1
            set EC_MERCHANT_REFValue "ec_MERCHANT_REF"
        }
        return $EC_MERCHANT_REFValue
    }
    proc staticSet_EC_MERCHANT_REF {value} {
        variable EC_MERCHANT_REFValue
        variable EC_MERCHANT_REFSet
        set EC_MERCHANT_REFSet 1
        set EC_MERCHANT_REFValue $value
    }
    variable EC_NBDS_CODEValue {}
    variable EC_NBDS_CODESet 0
    proc staticGet_EC_NBDS_CODE {} {
        variable EC_NBDS_CODEValue
        variable EC_NBDS_CODESet
        if {!$EC_NBDS_CODESet} {
            set EC_NBDS_CODESet 1
            set EC_NBDS_CODEValue "ec_NBDS_CODE"
        }
        return $EC_NBDS_CODEValue
    }
    proc staticSet_EC_NBDS_CODE {value} {
        variable EC_NBDS_CODEValue
        variable EC_NBDS_CODESet
        set EC_NBDS_CODESet 1
        set EC_NBDS_CODEValue $value
    }
    variable EC_OTHER_NAMEValue {}
    variable EC_OTHER_NAMESet 0
    proc staticGet_EC_OTHER_NAME {} {
        variable EC_OTHER_NAMEValue
        variable EC_OTHER_NAMESet
        if {!$EC_OTHER_NAMESet} {
            set EC_OTHER_NAMESet 1
            set EC_OTHER_NAMEValue "ec_other_name"
        }
        return $EC_OTHER_NAMEValue
    }
    proc staticSet_EC_OTHER_NAME {value} {
        variable EC_OTHER_NAMEValue
        variable EC_OTHER_NAMESet
        set EC_OTHER_NAMESet 1
        set EC_OTHER_NAMEValue $value
    }
    variable EC_PAYEEValue {}
    variable EC_PAYEESet 0
    proc staticGet_EC_PAYEE {} {
        variable EC_PAYEEValue
        variable EC_PAYEESet
        if {!$EC_PAYEESet} {
            set EC_PAYEESet 1
            set EC_PAYEEValue "ec_payee"
        }
        return $EC_PAYEEValue
    }
    proc staticSet_EC_PAYEE {value} {
        variable EC_PAYEEValue
        variable EC_PAYEESet
        set EC_PAYEESet 1
        set EC_PAYEEValue $value
    }
    variable EC_PAYMENT_TYPEValue {}
    variable EC_PAYMENT_TYPESet 0
    proc staticGet_EC_PAYMENT_TYPE {} {
        variable EC_PAYMENT_TYPEValue
        variable EC_PAYMENT_TYPESet
        if {!$EC_PAYMENT_TYPESet} {
            set EC_PAYMENT_TYPESet 1
            set EC_PAYMENT_TYPEValue "ec_payment_type"
        }
        return $EC_PAYMENT_TYPEValue
    }
    proc staticSet_EC_PAYMENT_TYPE {value} {
        variable EC_PAYMENT_TYPEValue
        variable EC_PAYMENT_TYPESet
        set EC_PAYMENT_TYPESet 1
        set EC_PAYMENT_TYPEValue $value
    }
    variable EC_RTValue {}
    variable EC_RTSet 0
    proc staticGet_EC_RT {} {
        variable EC_RTValue
        variable EC_RTSet
        if {!$EC_RTSet} {
            set EC_RTSet 1
            set EC_RTValue "ec_rt"
        }
        return $EC_RTValue
    }
    proc staticSet_EC_RT {value} {
        variable EC_RTValue
        variable EC_RTSet
        set EC_RTSet 1
        set EC_RTValue $value
    }
    variable EC_SERIAL_NUMBERValue {}
    variable EC_SERIAL_NUMBERSet 0
    proc staticGet_EC_SERIAL_NUMBER {} {
        variable EC_SERIAL_NUMBERValue
        variable EC_SERIAL_NUMBERSet
        if {!$EC_SERIAL_NUMBERSet} {
            set EC_SERIAL_NUMBERSet 1
            set EC_SERIAL_NUMBERValue "ec_serial_number"
        }
        return $EC_SERIAL_NUMBERValue
    }
    proc staticSet_EC_SERIAL_NUMBER {value} {
        variable EC_SERIAL_NUMBERValue
        variable EC_SERIAL_NUMBERSet
        set EC_SERIAL_NUMBERSet 1
        set EC_SERIAL_NUMBERValue $value
    }
    variable EC_STATEValue {}
    variable EC_STATESet 0
    proc staticGet_EC_STATE {} {
        variable EC_STATEValue
        variable EC_STATESet
        if {!$EC_STATESet} {
            set EC_STATESet 1
            set EC_STATEValue "ec_state"
        }
        return $EC_STATEValue
    }
    proc staticSet_EC_STATE {value} {
        variable EC_STATEValue
        variable EC_STATESet
        set EC_STATESet 1
        set EC_STATEValue $value
    }
    variable EC_TRANSACTION_DTValue {}
    variable EC_TRANSACTION_DTSet 0
    proc staticGet_EC_TRANSACTION_DT {} {
        variable EC_TRANSACTION_DTValue
        variable EC_TRANSACTION_DTSet
        if {!$EC_TRANSACTION_DTSet} {
            set EC_TRANSACTION_DTSet 1
            set EC_TRANSACTION_DTValue "ec_transaction_dt"
        }
        return $EC_TRANSACTION_DTValue
    }
    proc staticSet_EC_TRANSACTION_DT {value} {
        variable EC_TRANSACTION_DTValue
        variable EC_TRANSACTION_DTSet
        set EC_TRANSACTION_DTSet 1
        set EC_TRANSACTION_DTValue $value
    }
    variable EC_ZIPValue {}
    variable EC_ZIPSet 0
    proc staticGet_EC_ZIP {} {
        variable EC_ZIPValue
        variable EC_ZIPSet
        if {!$EC_ZIPSet} {
            set EC_ZIPSet 1
            set EC_ZIPValue "ec_zip"
        }
        return $EC_ZIPValue
    }
    proc staticSet_EC_ZIP {value} {
        variable EC_ZIPValue
        variable EC_ZIPSet
        set EC_ZIPSet 1
        set EC_ZIPValue $value
    }
    variable GRAND_TOTALValue {}
    variable GRAND_TOTALSet 0
    proc staticGet_GRAND_TOTAL {} {
        variable GRAND_TOTALValue
        variable GRAND_TOTALSet
        if {!$GRAND_TOTALSet} {
            set GRAND_TOTALSet 1
            set GRAND_TOTALValue "grand_total"
        }
        return $GRAND_TOTALValue
    }
    proc staticSet_GRAND_TOTAL {value} {
        variable GRAND_TOTALValue
        variable GRAND_TOTALSet
        set GRAND_TOTALSet 1
        set GRAND_TOTALValue $value
    }
    variable MERCHANT_TRACE_NBRValue {}
    variable MERCHANT_TRACE_NBRSet 0
    proc staticGet_MERCHANT_TRACE_NBR {} {
        variable MERCHANT_TRACE_NBRValue
        variable MERCHANT_TRACE_NBRSet
        if {!$MERCHANT_TRACE_NBRSet} {
            set MERCHANT_TRACE_NBRSet 1
            set MERCHANT_TRACE_NBRValue "merchant_trace_nbr"
        }
        return $MERCHANT_TRACE_NBRValue
    }
    proc staticSet_MERCHANT_TRACE_NBR {value} {
        variable MERCHANT_TRACE_NBRValue
        variable MERCHANT_TRACE_NBRSet
        set MERCHANT_TRACE_NBRSet 1
        set MERCHANT_TRACE_NBRValue $value
    }
    variable ORDER_NUMBERValue {}
    variable ORDER_NUMBERSet 0
    proc staticGet_ORDER_NUMBER {} {
        variable ORDER_NUMBERValue
        variable ORDER_NUMBERSet
        if {!$ORDER_NUMBERSet} {
            set ORDER_NUMBERSet 1
            set ORDER_NUMBERValue "order_number"
        }
        return $ORDER_NUMBERValue
    }
    proc staticSet_ORDER_NUMBER {value} {
        variable ORDER_NUMBERValue
        variable ORDER_NUMBERSet
        set ORDER_NUMBERSet 1
        set ORDER_NUMBERValue $value
    }
    variable ORIGINAL_AMOUNTValue {}
    variable ORIGINAL_AMOUNTSet 0
    proc staticGet_ORIGINAL_AMOUNT {} {
        variable ORIGINAL_AMOUNTValue
        variable ORIGINAL_AMOUNTSet
        if {!$ORIGINAL_AMOUNTSet} {
            set ORIGINAL_AMOUNTSet 1
            set ORIGINAL_AMOUNTValue "original_amount"
        }
        return $ORIGINAL_AMOUNTValue
    }
    proc staticSet_ORIGINAL_AMOUNT {value} {
        variable ORIGINAL_AMOUNTValue
        variable ORIGINAL_AMOUNTSet
        set ORIGINAL_AMOUNTSet 1
        set ORIGINAL_AMOUNTValue $value
    }
    variable ORIGINAL_TRANDATE_MMValue {}
    variable ORIGINAL_TRANDATE_MMSet 0
    proc staticGet_ORIGINAL_TRANDATE_MM {} {
        variable ORIGINAL_TRANDATE_MMValue
        variable ORIGINAL_TRANDATE_MMSet
        if {!$ORIGINAL_TRANDATE_MMSet} {
            set ORIGINAL_TRANDATE_MMSet 1
            set ORIGINAL_TRANDATE_MMValue "original_trandate_mm"
        }
        return $ORIGINAL_TRANDATE_MMValue
    }
    proc staticSet_ORIGINAL_TRANDATE_MM {value} {
        variable ORIGINAL_TRANDATE_MMValue
        variable ORIGINAL_TRANDATE_MMSet
        set ORIGINAL_TRANDATE_MMSet 1
        set ORIGINAL_TRANDATE_MMValue $value
    }
    variable ORIGINAL_TRANDATE_DDValue {}
    variable ORIGINAL_TRANDATE_DDSet 0
    proc staticGet_ORIGINAL_TRANDATE_DD {} {
        variable ORIGINAL_TRANDATE_DDValue
        variable ORIGINAL_TRANDATE_DDSet
        if {!$ORIGINAL_TRANDATE_DDSet} {
            set ORIGINAL_TRANDATE_DDSet 1
            set ORIGINAL_TRANDATE_DDValue "original_trandate_dd"
        }
        return $ORIGINAL_TRANDATE_DDValue
    }
    proc staticSet_ORIGINAL_TRANDATE_DD {value} {
        variable ORIGINAL_TRANDATE_DDValue
        variable ORIGINAL_TRANDATE_DDSet
        set ORIGINAL_TRANDATE_DDSet 1
        set ORIGINAL_TRANDATE_DDValue $value
    }
    variable ORIGINAL_TRANDATE_YYYYValue {}
    variable ORIGINAL_TRANDATE_YYYYSet 0
    proc staticGet_ORIGINAL_TRANDATE_YYYY {} {
        variable ORIGINAL_TRANDATE_YYYYValue
        variable ORIGINAL_TRANDATE_YYYYSet
        if {!$ORIGINAL_TRANDATE_YYYYSet} {
            set ORIGINAL_TRANDATE_YYYYSet 1
            set ORIGINAL_TRANDATE_YYYYValue "original_trandate_yyyy"
        }
        return $ORIGINAL_TRANDATE_YYYYValue
    }
    proc staticSet_ORIGINAL_TRANDATE_YYYY {value} {
        variable ORIGINAL_TRANDATE_YYYYValue
        variable ORIGINAL_TRANDATE_YYYYSet
        set ORIGINAL_TRANDATE_YYYYSet 1
        set ORIGINAL_TRANDATE_YYYYValue $value
    }
    variable ORIGINAL_REFERENCEValue {}
    variable ORIGINAL_REFERENCESet 0
    proc staticGet_ORIGINAL_REFERENCE {} {
        variable ORIGINAL_REFERENCEValue
        variable ORIGINAL_REFERENCESet
        if {!$ORIGINAL_REFERENCESet} {
            set ORIGINAL_REFERENCESet 1
            set ORIGINAL_REFERENCEValue "original_reference"
        }
        return $ORIGINAL_REFERENCEValue
    }
    proc staticSet_ORIGINAL_REFERENCE {value} {
        variable ORIGINAL_REFERENCEValue
        variable ORIGINAL_REFERENCESet
        set ORIGINAL_REFERENCESet 1
        set ORIGINAL_REFERENCEValue $value
    }
    variable PRODUCT_DESCRIPTIONValue {}
    variable PRODUCT_DESCRIPTIONSet 0
    proc staticGet_PRODUCT_DESCRIPTION {} {
        variable PRODUCT_DESCRIPTIONValue
        variable PRODUCT_DESCRIPTIONSet
        if {!$PRODUCT_DESCRIPTIONSet} {
            set PRODUCT_DESCRIPTIONSet 1
            set PRODUCT_DESCRIPTIONValue "product_description"
        }
        return $PRODUCT_DESCRIPTIONValue
    }
    proc staticSet_PRODUCT_DESCRIPTION {value} {
        variable PRODUCT_DESCRIPTIONValue
        variable PRODUCT_DESCRIPTIONSet
        set PRODUCT_DESCRIPTIONSet 1
        set PRODUCT_DESCRIPTIONValue $value
    }
    variable PURCHASE_ORDER_NUMBERValue {}
    variable PURCHASE_ORDER_NUMBERSet 0
    proc staticGet_PURCHASE_ORDER_NUMBER {} {
        variable PURCHASE_ORDER_NUMBERValue
        variable PURCHASE_ORDER_NUMBERSet
        if {!$PURCHASE_ORDER_NUMBERSet} {
            set PURCHASE_ORDER_NUMBERSet 1
            set PURCHASE_ORDER_NUMBERValue "purchase_order_number"
        }
        return $PURCHASE_ORDER_NUMBERValue
    }
    proc staticSet_PURCHASE_ORDER_NUMBER {value} {
        variable PURCHASE_ORDER_NUMBERValue
        variable PURCHASE_ORDER_NUMBERSet
        set PURCHASE_ORDER_NUMBERSet 1
        set PURCHASE_ORDER_NUMBERValue $value
    }
    variable SALES_TAXValue {}
    variable SALES_TAXSet 0
    proc staticGet_SALES_TAX {} {
        variable SALES_TAXValue
        variable SALES_TAXSet
        if {!$SALES_TAXSet} {
            set SALES_TAXSet 1
            set SALES_TAXValue "sales_tax"
        }
        return $SALES_TAXValue
    }
    proc staticSet_SALES_TAX {value} {
        variable SALES_TAXValue
        variable SALES_TAXSet
        set SALES_TAXSet 1
        set SALES_TAXValue $value
    }
}


