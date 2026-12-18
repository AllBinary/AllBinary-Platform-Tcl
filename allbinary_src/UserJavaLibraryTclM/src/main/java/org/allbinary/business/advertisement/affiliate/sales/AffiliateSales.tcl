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
# package org.allbinary.business.advertisement.affiliate.sales

if {[info object isa class ::AffiliateSales]} {
    oo::define ::AffiliateSales superclass ::JObject
} else {
oo::class create ::AffiliateSales {
    superclass ::JObject
}
}

oo::define ::AffiliateSales {
    method initDefaults_AffiliateSales {} {
    }
    method initFields_AffiliateSales {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method isValid {} {
        return true
    }
}
jregisterclass {org.allbinary.business.advertisement.affiliate.sales.AffiliateSales} ::AffiliateSales

namespace eval ::AffiliateSales {
}


