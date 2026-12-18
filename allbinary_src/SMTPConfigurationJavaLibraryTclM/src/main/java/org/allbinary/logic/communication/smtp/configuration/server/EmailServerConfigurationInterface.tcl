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
# package org.allbinary.logic.communication.smtp.configuration.server

if {[info object isa class ::EmailServerConfigurationInterface]} {
    oo::define ::EmailServerConfigurationInterface superclass ::JObject
} else {
oo::class create ::EmailServerConfigurationInterface {
    superclass ::JObject
}
}

oo::define ::EmailServerConfigurationInterface {
    method initDefaults_EmailServerConfigurationInterface {} {
    }
    method initFields_EmailServerConfigurationInterface {} {
        return
    }
    

    method setSmtpServer {value} {
        ::error [jexception AbstractMethodError setSmtpServer]
    }
    

    method getSmtpServer {} {
        ::error [jexception AbstractMethodError getSmtpServer]
    }
    

    method getAccountName {} {
        ::error [jexception AbstractMethodError getAccountName]
    }
    

    method setAccountName {accountName} {
        ::error [jexception AbstractMethodError setAccountName]
    }
    

    method getPassword {} {
        ::error [jexception AbstractMethodError getPassword]
    }
    

    method setPassword {password} {
        ::error [jexception AbstractMethodError setPassword]
    }
    

    method log {} {
        ::error [jexception AbstractMethodError log]
    }
    

    method toString {} {
        ::error [jexception AbstractMethodError toString]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface} ::EmailServerConfigurationInterface

namespace eval ::EmailServerConfigurationInterface {
}


