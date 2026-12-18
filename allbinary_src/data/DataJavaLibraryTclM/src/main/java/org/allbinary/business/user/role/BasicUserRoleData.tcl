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
# package org.allbinary.business.user.role

if {[info object isa class ::BasicUserRoleData]} {
    oo::define ::BasicUserRoleData superclass ::JObject
} else {
oo::class create ::BasicUserRoleData {
    superclass ::JObject
}
}

oo::define ::BasicUserRoleData {
    method initDefaults_BasicUserRoleData {} {
    }
    method initFields_BasicUserRoleData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.role.BasicUserRoleData} ::BasicUserRoleData

namespace eval ::BasicUserRoleData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "BASIC_USER_ROLE_NAME"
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


