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
# package org.allbinary.business.user.modules.customer.wholesale

if {[info object isa class ::WholesaleUserFactory]} {
    oo::define ::WholesaleUserFactory superclass ::JObject
} else {
oo::class create ::WholesaleUserFactory {
    superclass ::JObject
}
}

oo::define ::WholesaleUserFactory {
    method initDefaults_WholesaleUserFactory {} {
    }
    method initFields_WholesaleUserFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 0} {
        return [::WholesaleUser new]
            return
        }
        if {[llength $args] == 1} {
            lassign $args hashMap
        return [::WholesaleUser new $hashMap]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.business.user.modules.customer.wholesale.WholesaleUserFactory} ::WholesaleUserFactory {::UserFactoryInterface}

namespace eval ::WholesaleUserFactory {
}


