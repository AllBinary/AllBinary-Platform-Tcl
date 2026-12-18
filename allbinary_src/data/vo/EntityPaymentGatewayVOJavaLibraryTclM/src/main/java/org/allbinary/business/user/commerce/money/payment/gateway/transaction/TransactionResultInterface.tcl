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

if {[info object isa class ::TransactionResultInterface]} {
    oo::define ::TransactionResultInterface superclass ::JObject
} else {
oo::class create ::TransactionResultInterface {
    superclass ::JObject
}
}

oo::define ::TransactionResultInterface {
    method initDefaults_TransactionResultInterface {} {
    }
    method initFields_TransactionResultInterface {} {
        return
    }
    

    method toString {} {
        ::error [jexception AbstractMethodError toString]
    }
    

    method getValues {} {
        ::error [jexception AbstractMethodError getValues]
    }
    

    method getResult {} {
        ::error [jexception AbstractMethodError getResult]
    }
    

    method getPnRef {} {
        ::error [jexception AbstractMethodError getPnRef]
    }
    

    method getRespMsg {} {
        ::error [jexception AbstractMethodError getRespMsg]
    }
    

    method getAvsAddr {} {
        ::error [jexception AbstractMethodError getAvsAddr]
    }
    

    method getAvsZip {} {
        ::error [jexception AbstractMethodError getAvsZip]
    }
    

    method getOrigResult {} {
        ::error [jexception AbstractMethodError getOrigResult]
    }
    

    method getStatus {} {
        ::error [jexception AbstractMethodError getStatus]
    }
    

    method getFraudCode {} {
        ::error [jexception AbstractMethodError getFraudCode]
    }
    

    method getFraudMsg {} {
        ::error [jexception AbstractMethodError getFraudMsg]
    }
    

    method getErrCode {} {
        ::error [jexception AbstractMethodError getErrCode]
    }
    

    method getScore {} {
        ::error [jexception AbstractMethodError getScore]
    }
    

    method getReason1 {} {
        ::error [jexception AbstractMethodError getReason1]
    }
    

    method getReason2 {} {
        ::error [jexception AbstractMethodError getReason2]
    }
    

    method getReason3 {} {
        ::error [jexception AbstractMethodError getReason3]
    }
    

    method getException1 {} {
        ::error [jexception AbstractMethodError getException1]
    }
    

    method getException2 {} {
        ::error [jexception AbstractMethodError getException2]
    }
    

    method getException3 {} {
        ::error [jexception AbstractMethodError getException3]
    }
    

    method getException4 {} {
        ::error [jexception AbstractMethodError getException4]
    }
    

    method getException5 {} {
        ::error [jexception AbstractMethodError getException5]
    }
    

    method getException6 {} {
        ::error [jexception AbstractMethodError getException6]
    }
    

    method getException7 {} {
        ::error [jexception AbstractMethodError getException7]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface} ::TransactionResultInterface

namespace eval ::TransactionResultInterface {
}


