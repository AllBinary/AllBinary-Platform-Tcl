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
# package org.allbinary.business.user.commerce.money.tax.modules

if {[info object isa class ::TaxModuleInterface]} {
    oo::define ::TaxModuleInterface superclass ::JObject
} else {
oo::class create ::TaxModuleInterface {
    superclass ::JObject
}
}

oo::define ::TaxModuleInterface {
    method initDefaults_TaxModuleInterface {} {
    }
    method initFields_TaxModuleInterface {} {
        return
    }
    

    method getTaxRate {streetAddress storeFrontInterface} {
        ::error [jexception AbstractMethodError getTaxRate]
    }
    

    method isValid {streetAddress storeFrontInterface} {
        ::error [jexception AbstractMethodError isValid]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface} ::TaxModuleInterface

namespace eval ::TaxModuleInterface {
}


