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
# package org.allbinary.business.user

if {[info object isa class ::CreateUserFactory]} {
    oo::define ::CreateUserFactory superclass ::JObject
} else {
oo::class create ::CreateUserFactory {
    superclass ::JObject
}
}

oo::define ::CreateUserFactory {
    method initDefaults_CreateUserFactory {} {
    }
    method initFields_CreateUserFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.business.user.CreateUserFactory} ::CreateUserFactory

namespace eval ::CreateUserFactory {
    proc getInstance {hashMap} {
        if {[expr {$hashMap ne {}}]} {
            set roleString [$hashMap get [jstr [::UserRoleData::staticGet_NAME]]]
            if {[expr {![[::StringValidationUtil::getInstance] isEmpty $roleString]}]} {
                set role [::UserRoleB::getRole $roleString]
                return [[$role getUserFactory] getInstance $hashMap]
            } else {
                ::error [jexception Exception "No Role Specified"]
            }
        } else {
            ::error [jexception Exception "Null HashMap"]
        }
    }
}


