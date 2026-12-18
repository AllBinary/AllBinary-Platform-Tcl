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
# package org.allbinary.data.tables.user

if {[info object isa class ::UserEntityInterface]} {
    oo::define ::UserEntityInterface superclass ::JObject
} else {
oo::class create ::UserEntityInterface {
    superclass ::JObject
}
}

oo::define ::UserEntityInterface {
    method initDefaults_UserEntityInterface {} {
    }
    method initFields_UserEntityInterface {} {
        return
    }
    

    method getAdministrators {} {
        ::error [jexception AbstractMethodError getAdministrators]
    }
    

    method getStoreManagers {storeFrontInterface} {
        ::error [jexception AbstractMethodError getStoreManagers]
    }
    

    method getCustomers {} {
        ::error [jexception AbstractMethodError getCustomers]
    }
    

    method getUsersWithRole {userRole} {
        ::error [jexception AbstractMethodError getUsersWithRole]
    }
    

    method getUsers {storeFrontInterface} {
        ::error [jexception AbstractMethodError getUsers]
    }
    

    method getUser {userName} {
        ::error [jexception AbstractMethodError getUser]
    }
    

    method login {userName password} {
        ::error [jexception AbstractMethodError login]
    }
    

    method deleteWhere {key value} {
        ::error [jexception AbstractMethodError deleteWhere]
    }
    

    method insert {values} {
        ::error [jexception AbstractMethodError insert]
    }
    

    method update {userName updatedValues} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.data.tables.user.UserEntityInterface} ::UserEntityInterface {::BasicDataTableInterface}

namespace eval ::UserEntityInterface {
}


