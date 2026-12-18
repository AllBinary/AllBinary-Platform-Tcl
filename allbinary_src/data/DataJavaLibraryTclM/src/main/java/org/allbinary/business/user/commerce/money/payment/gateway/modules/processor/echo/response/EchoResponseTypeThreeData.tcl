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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response

if {[info object isa class ::EchoResponseTypeThreeData]} {
    oo::define ::EchoResponseTypeThreeData superclass ::JObject
} else {
oo::class create ::EchoResponseTypeThreeData {
    superclass ::JObject
}
}

oo::define ::EchoResponseTypeThreeData {
    method initDefaults_EchoResponseTypeThreeData {} {
    }
    method initFields_EchoResponseTypeThreeData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response.EchoResponseTypeThreeData} ::EchoResponseTypeThreeData

namespace eval ::EchoResponseTypeThreeData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "ECHOTYPE3"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
}


