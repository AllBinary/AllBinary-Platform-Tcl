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

if {[info object isa class ::FtpConfiguration]} {
    oo::define ::FtpConfiguration superclass ::JObject
} else {
oo::class create ::FtpConfiguration {
    superclass ::JObject
}
}

oo::define ::FtpConfiguration {
    method initDefaults_FtpConfiguration {} {
        my variable ftpServer ftpPath ftpUserName ftpPassword
        set ftpServer {}
        set ftpPath {}
        set ftpUserName {}
        set ftpPassword {}
    }
    method initFields_FtpConfiguration {} {
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_FtpConfiguration
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_FtpConfiguration_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_FtpConfiguration_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching FtpConfiguration constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_FtpConfiguration_1 {} {
    }
    
    method jctor_FtpConfiguration_2 {hashMap} {
        my jset ftpServer [$hashMap get [::FtpConfigurationData::staticGet_SERVER]]
        my jset ftpPath [$hashMap get [::FtpConfigurationData::staticGet_PATH]]
        my jset ftpUserName [$hashMap get [::FtpConfigurationData::staticGet_USERNAME]]
        my jset ftpPassword [$hashMap get [::FtpConfigurationData::staticGet_PASSWORD]]
    }
    

    method getServer {} {
        return [my jget ftpServer]
    }
    

    method getPath {} {
        return [my jget ftpPath]
    }
    

    method getUserName {} {
        return [my jget ftpUserName]
    }
    

    method getPassword {} {
        return [my jget ftpPassword]
    }
    

    method setServer {value} {
        my jset ftpServer $value
    }
    

    method setPath {value} {
        my jset ftpPath $value
    }
    

    method setUserName {value} {
        my jset ftpUserName $value
    }
    

    method setPassword {value} {
        my jset ftpPassword $value
    }
}
jregisterclass {org.allbinary.logic.communication.ftp.configuration.FtpConfiguration} ::FtpConfiguration {::FtpConfigurationInterface}

namespace eval ::FtpConfiguration {
}


