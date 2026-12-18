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
# package org.allbinary.business.user.modules.admin

if {[info object isa class ::AdminUserFactory]} {
    oo::define ::AdminUserFactory superclass ::JObject
} else {
oo::class create ::AdminUserFactory {
    superclass ::JObject
}
}

oo::define ::AdminUserFactory {
    method initDefaults_AdminUserFactory {} {
    }
    method initFields_AdminUserFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 0} {
        return [::AdminUser new]
            return
        }
        if {[llength $args] == 1} {
            lassign $args hashMap
        return [::AdminUser new $hashMap]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.business.user.modules.admin.AdminUserFactory} ::AdminUserFactory {::UserFactoryInterface}

namespace eval ::AdminUserFactory {
}


