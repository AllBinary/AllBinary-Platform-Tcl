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
# package org.allbinary.business.init.db

if {[info object isa class ::DatabaseConnectionInfoInterface]} {
    oo::define ::DatabaseConnectionInfoInterface superclass ::JObject
} else {
oo::class create ::DatabaseConnectionInfoInterface {
    superclass ::JObject
}
}

oo::define ::DatabaseConnectionInfoInterface {
    method initDefaults_DatabaseConnectionInfoInterface {} {
    }
    method initFields_DatabaseConnectionInfoInterface {} {
        return
    }
    

    method getUrl {} {
        ::error [jexception AbstractMethodError getUrl]
    }
    

    method getJdbcDriver {} {
        ::error [jexception AbstractMethodError getJdbcDriver]
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method getUserName {} {
        ::error [jexception AbstractMethodError getUserName]
    }
    

    method getPassword {} {
        ::error [jexception AbstractMethodError getPassword]
    }
    

    method getHost {} {
        ::error [jexception AbstractMethodError getHost]
    }
    

    method getSchema {} {
        ::error [jexception AbstractMethodError getSchema]
    }
    

    method getServer {} {
        ::error [jexception AbstractMethodError getServer]
    }
    

    method getPort {} {
        ::error [jexception AbstractMethodError getPort]
    }
    

    method setJdbcDriver {value} {
        ::error [jexception AbstractMethodError setJdbcDriver]
    }
    

    method setName {value} {
        ::error [jexception AbstractMethodError setName]
    }
    

    method setUserName {value} {
        ::error [jexception AbstractMethodError setUserName]
    }
    

    method setPassword {value} {
        ::error [jexception AbstractMethodError setPassword]
    }
    

    method setSchema {value} {
        ::error [jexception AbstractMethodError setSchema]
    }
    

    method setServer {value} {
        ::error [jexception AbstractMethodError setServer]
    }
    

    method setPort {value} {
        ::error [jexception AbstractMethodError setPort]
    }
    

    method getUserNameKey {} {
        ::error [jexception AbstractMethodError getUserNameKey]
    }
    

    method getPasswordKey {} {
        ::error [jexception AbstractMethodError getPasswordKey]
    }
}
jregisterclass {org.allbinary.business.init.db.DatabaseConnectionInfoInterface} ::DatabaseConnectionInfoInterface

namespace eval ::DatabaseConnectionInfoInterface {
}


