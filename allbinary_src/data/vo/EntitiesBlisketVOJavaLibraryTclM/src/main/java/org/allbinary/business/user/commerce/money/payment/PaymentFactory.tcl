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

if {[info object isa class ::PaymentFactory]} {
    oo::define ::PaymentFactory superclass ::JObject
} else {
oo::class create ::PaymentFactory {
    superclass ::JObject
}
}

oo::define ::PaymentFactory {
    method initDefaults_PaymentFactory {} {
    }
    method initFields_PaymentFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.PaymentFactory} ::PaymentFactory

namespace eval ::PaymentFactory {
    proc getInstance {request} {
        set logUtil [::LogUtil::getInstance]
        try {
            return [::Payment new $request]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget FACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] "PaymentFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


