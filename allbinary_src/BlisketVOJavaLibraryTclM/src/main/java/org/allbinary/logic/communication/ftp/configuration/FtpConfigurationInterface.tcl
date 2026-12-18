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
# package org.allbinary.logic.communication.ftp.configuration

if {[info object isa class ::FtpConfigurationInterface]} {
    oo::define ::FtpConfigurationInterface superclass ::JObject
} else {
oo::class create ::FtpConfigurationInterface {
    superclass ::JObject
}
}

oo::define ::FtpConfigurationInterface {
    method initDefaults_FtpConfigurationInterface {} {
    }
    method initFields_FtpConfigurationInterface {} {
        return
    }
    

    method getServer {} {
        ::error [jexception AbstractMethodError getServer]
    }
    

    method getPath {} {
        ::error [jexception AbstractMethodError getPath]
    }
    

    method getUserName {} {
        ::error [jexception AbstractMethodError getUserName]
    }
    

    method getPassword {} {
        ::error [jexception AbstractMethodError getPassword]
    }
    

    method setServer {value} {
        ::error [jexception AbstractMethodError setServer]
    }
    

    method setPath {value} {
        ::error [jexception AbstractMethodError setPath]
    }
    

    method setUserName {value} {
        ::error [jexception AbstractMethodError setUserName]
    }
    

    method setPassword {value} {
        ::error [jexception AbstractMethodError setPassword]
    }
}
jregisterclass {org.allbinary.logic.communication.ftp.configuration.FtpConfigurationInterface} ::FtpConfigurationInterface

namespace eval ::FtpConfigurationInterface {
}


