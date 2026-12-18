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
# package org.allbinary.data.tables.user.commerce.money.payment.gateway

if {[info object isa class ::PaymentGatewayEntityFactory]} {
    oo::define ::PaymentGatewayEntityFactory superclass ::JObject
} else {
oo::class create ::PaymentGatewayEntityFactory {
    superclass ::JObject
}
}

oo::define ::PaymentGatewayEntityFactory {
    method initDefaults_PaymentGatewayEntityFactory {} {
    }
    method initFields_PaymentGatewayEntityFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory} ::PaymentGatewayEntityFactory

namespace eval ::PaymentGatewayEntityFactory {
    proc getInstance {} {
        set logUtil [::LogUtil::getInstance]
        try {
            return [::PaymentGatewayEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] "PaymentGatewayEntityFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            ::error $e
        }
    }
}


