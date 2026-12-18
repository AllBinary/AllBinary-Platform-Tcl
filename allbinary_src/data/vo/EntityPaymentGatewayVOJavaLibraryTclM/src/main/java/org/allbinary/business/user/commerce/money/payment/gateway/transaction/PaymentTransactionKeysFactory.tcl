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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

if {[info object isa class ::PaymentTransactionKeysFactory]} {
    oo::define ::PaymentTransactionKeysFactory superclass ::JObject
} else {
oo::class create ::PaymentTransactionKeysFactory {
    superclass ::JObject
}
}

oo::define ::PaymentTransactionKeysFactory {
    method initDefaults_PaymentTransactionKeysFactory {} {
        my variable TRXTYPE TENDER ACCT EXPDATE AMT AUTHCODE MICR CHECKNUM NAME STREET CITY STATE ZIP DL EMAIL COMMENT1 COMMENT2 ORIGID PONUM DESC DESC1TO4 INVNUM SHIPTOZIP SWIPE TAXAMT COMMCARD DUTYAMT FRIEGHTAMT ORDERDATE TAXEXEMPT COUNTRYCODE CUSTCODE CVV2 ABA ACCTTYPE DISCOUNT FIRSTNAME LASTNAME SHIPFROMZIP PRENOTE CHKTYPE DOB PHONENUM SS COMPANYNAME COUNTRY FREIGHTAMT SHIPTOCITY SHIPTOFIRSTNAME SHIPTOLASTNAME SHIPTOSTATE SHIPTOSTREET SPECIAL1 SPECIAL2 SPECIAL3 PARTNER VENDOR USER PWD CHKNUM AVSADDR AVSZIP PNREF RESPMSG RESULT ORIGRESULT STATUS FRAUDCODE FRAUDMSG ERRCODE SCORE REASON1 REASON2 REASON3 EXCEPTION1 EXCEPTION2 EXCEPTION3 EXCEPTION4 EXCEPTION5 EXCEPTION6 EXCEPTION7
        set TRXTYPE {}
        set TENDER {}
        set ACCT {}
        set EXPDATE {}
        set AMT {}
        set AUTHCODE {}
        set MICR {}
        set CHECKNUM {}
        set NAME {}
        set STREET {}
        set CITY {}
        set STATE {}
        set ZIP {}
        set DL {}
        set EMAIL {}
        set COMMENT1 {}
        set COMMENT2 {}
        set ORIGID {}
        set PONUM {}
        set DESC {}
        set DESC1TO4 {}
        set INVNUM {}
        set SHIPTOZIP {}
        set SWIPE {}
        set TAXAMT {}
        set COMMCARD {}
        set DUTYAMT {}
        set FRIEGHTAMT {}
        set ORDERDATE {}
        set TAXEXEMPT {}
        set COUNTRYCODE {}
        set CUSTCODE {}
        set CVV2 {}
        set ABA {}
        set ACCTTYPE {}
        set DISCOUNT {}
        set FIRSTNAME {}
        set LASTNAME {}
        set SHIPFROMZIP {}
        set PRENOTE {}
        set CHKTYPE {}
        set DOB {}
        set PHONENUM {}
        set SS {}
        set COMPANYNAME {}
        set COUNTRY {}
        set FREIGHTAMT {}
        set SHIPTOCITY {}
        set SHIPTOFIRSTNAME {}
        set SHIPTOLASTNAME {}
        set SHIPTOSTATE {}
        set SHIPTOSTREET {}
        set SPECIAL1 {}
        set SPECIAL2 {}
        set SPECIAL3 {}
        set PARTNER {}
        set VENDOR {}
        set USER {}
        set PWD {}
        set CHKNUM {}
        set AVSADDR {}
        set AVSZIP {}
        set PNREF {}
        set RESPMSG {}
        set RESULT {}
        set ORIGRESULT {}
        set STATUS {}
        set FRAUDCODE {}
        set FRAUDMSG {}
        set ERRCODE {}
        set SCORE {}
        set REASON1 {}
        set REASON2 {}
        set REASON3 {}
        set EXCEPTION1 {}
        set EXCEPTION2 {}
        set EXCEPTION3 {}
        set EXCEPTION4 {}
        set EXCEPTION5 {}
        set EXCEPTION6 {}
        set EXCEPTION7 {}
    }
    method initFields_PaymentTransactionKeysFactory {} {
        my jset TRXTYPE [::PaymentTransactionKeys new "TRXTYPE"]
        my jset TENDER [::PaymentTransactionKeys new "TENDER"]
        my jset ACCT [::PaymentTransactionKeys new "ACCT"]
        my jset EXPDATE [::PaymentTransactionKeys new "EXPDATE"]
        my jset AMT [::PaymentTransactionKeys new "AMT"]
        my jset AUTHCODE [::PaymentTransactionKeys new "AUTHCODE"]
        my jset MICR [::PaymentTransactionKeys new "MICR"]
        my jset CHECKNUM [::PaymentTransactionKeys new "CHECKNUM"]
        my jset NAME [::PaymentTransactionKeys new "NAME"]
        my jset STREET [::PaymentTransactionKeys new "STREET"]
        my jset CITY [::PaymentTransactionKeys new "CITY"]
        my jset STATE [::PaymentTransactionKeys new "STATE"]
        my jset ZIP [::PaymentTransactionKeys new "ZIP"]
        my jset DL [::PaymentTransactionKeys new "DL"]
        my jset EMAIL [::PaymentTransactionKeys new "EMAIL"]
        my jset COMMENT1 [::PaymentTransactionKeys new "COMMENT1"]
        my jset COMMENT2 [::PaymentTransactionKeys new "COMMENT2"]
        my jset ORIGID [::PaymentTransactionKeys new "ORIGID"]
        my jset PONUM [::PaymentTransactionKeys new "PONUM"]
        my jset DESC [::PaymentTransactionKeys new "PaymentTransactionDESC"]
        my jset DESC1TO4 [::PaymentTransactionKeys new "DESC1TO4"]
        my jset INVNUM [::PaymentTransactionKeys new "INVNUM"]
        my jset SHIPTOZIP [::PaymentTransactionKeys new "SHIPTOZIP"]
        my jset SWIPE [::PaymentTransactionKeys new "SWIPE"]
        my jset TAXAMT [::PaymentTransactionKeys new "TAXAMT"]
        my jset COMMCARD [::PaymentTransactionKeys new "COMMCARD"]
        my jset DUTYAMT [::PaymentTransactionKeys new "DUTYAMT"]
        my jset FRIEGHTAMT [::PaymentTransactionKeys new "FRIEGHTAMT"]
        my jset ORDERDATE [::PaymentTransactionKeys new "ORDERDATE"]
        my jset TAXEXEMPT [::PaymentTransactionKeys new "TAXEXEMPT"]
        my jset COUNTRYCODE [::PaymentTransactionKeys new "COUNTRYCODE"]
        my jset CUSTCODE [::PaymentTransactionKeys new "CUSTCODE"]
        my jset CVV2 [::PaymentTransactionKeys new "CVV2"]
        my jset ABA [::PaymentTransactionKeys new "ABA"]
        my jset ACCTTYPE [::PaymentTransactionKeys new "ACCTTYPE"]
        my jset DISCOUNT [::PaymentTransactionKeys new "DISCOUNT"]
        my jset FIRSTNAME [::PaymentTransactionKeys new "FIRSTNAME"]
        my jset LASTNAME [::PaymentTransactionKeys new "LASNAME"]
        my jset SHIPFROMZIP [::PaymentTransactionKeys new "SHIPFROMZIP"]
        my jset PRENOTE [::PaymentTransactionKeys new "PRENOTE"]
        my jset CHKTYPE [::PaymentTransactionKeys new "CHKTYPE"]
        my jset DOB [::PaymentTransactionKeys new "DOB"]
        my jset PHONENUM [::PaymentTransactionKeys new "PHONENUM"]
        my jset SS [::PaymentTransactionKeys new "SS"]
        my jset COMPANYNAME [::PaymentTransactionKeys new "COMPANYNAME"]
        my jset COUNTRY [::PaymentTransactionKeys new "COUNTRY"]
        my jset FREIGHTAMT [::PaymentTransactionKeys new "FREIGHTAMT"]
        my jset SHIPTOCITY [::PaymentTransactionKeys new "SHIPTOCITY"]
        my jset SHIPTOFIRSTNAME [::PaymentTransactionKeys new "SHIPTOFIRSTNAME"]
        my jset SHIPTOLASTNAME [::PaymentTransactionKeys new "SHIPTOLASTNAME"]
        my jset SHIPTOSTATE [::PaymentTransactionKeys new "SHIPTOSTATE"]
        my jset SHIPTOSTREET [::PaymentTransactionKeys new "SHIPTOSTREET"]
        my jset SPECIAL1 [::PaymentTransactionKeys new "SPECIAL1"]
        my jset SPECIAL2 [::PaymentTransactionKeys new "SPECIAL2"]
        my jset SPECIAL3 [::PaymentTransactionKeys new "SPECIAL3"]
        my jset PARTNER [::PaymentTransactionKeys new "PARTNER"]
        my jset VENDOR [::PaymentTransactionKeys new "VENDOR"]
        my jset USER [::PaymentTransactionKeys new "USER"]
        my jset PWD [::PaymentTransactionKeys new "PWD"]
        my jset CHKNUM [::PaymentTransactionKeys new "CHKNUM"]
        my jset AVSADDR [::PaymentTransactionKeys new "AVSADDR"]
        my jset AVSZIP [::PaymentTransactionKeys new "AVSZIP"]
        my jset PNREF [::PaymentTransactionKeys new "PNREF"]
        my jset RESPMSG [::PaymentTransactionKeys new "RESPMSG"]
        my jset RESULT [::PaymentTransactionKeys new "RESULT"]
        my jset ORIGRESULT [::PaymentTransactionKeys new "ORIGRESULT"]
        my jset STATUS [::PaymentTransactionKeys new "STATUS"]
        my jset FRAUDCODE [::PaymentTransactionKeys new "FRAUDCODE"]
        my jset FRAUDMSG [::PaymentTransactionKeys new "FRAUDMSG"]
        my jset ERRCODE [::PaymentTransactionKeys new "ERRCODE"]
        my jset SCORE [::PaymentTransactionKeys new "SCORE"]
        my jset REASON1 [::PaymentTransactionKeys new "REASON1"]
        my jset REASON2 [::PaymentTransactionKeys new "REASON2"]
        my jset REASON3 [::PaymentTransactionKeys new "REASON3"]
        my jset EXCEPTION1 [::PaymentTransactionKeys new "EXCEPTION1"]
        my jset EXCEPTION2 [::PaymentTransactionKeys new "EXCEPTION2"]
        my jset EXCEPTION3 [::PaymentTransactionKeys new "EXCEPTION3"]
        my jset EXCEPTION4 [::PaymentTransactionKeys new "EXCEPTION4"]
        my jset EXCEPTION5 [::PaymentTransactionKeys new "EXCEPTION5"]
        my jset EXCEPTION6 [::PaymentTransactionKeys new "EXCEPTION6"]
        my jset EXCEPTION7 [::PaymentTransactionKeys new "EXCEPTION7"]
        return
    }

    constructor {} {
        my initDefaults_PaymentTransactionKeysFactory
        next
        my initFields_PaymentTransactionKeysFactory
    }
    
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory} ::PaymentTransactionKeysFactory

namespace eval ::PaymentTransactionKeysFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PaymentTransactionKeysFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::PaymentTransactionKeysFactory::staticGet_instance]
    }
}


