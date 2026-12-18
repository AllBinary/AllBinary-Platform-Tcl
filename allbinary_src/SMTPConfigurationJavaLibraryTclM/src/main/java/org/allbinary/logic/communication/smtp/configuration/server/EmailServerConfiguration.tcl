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

if {[info object isa class ::EmailServerConfiguration]} {
    oo::define ::EmailServerConfiguration superclass ::JObject
} else {
oo::class create ::EmailServerConfiguration {
    superclass ::JObject
}
}

oo::define ::EmailServerConfiguration {
    method initDefaults_EmailServerConfiguration {} {
        my variable logUtil accountName password smtpServer
        set logUtil {}
        set accountName {}
        set password {}
        set smtpServer {}
    }
    method initFields_EmailServerConfiguration {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_EmailServerConfiguration
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_EmailServerConfiguration_1 {*}$jctorArgs]
                next 
                my initFields_EmailServerConfiguration
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_EmailServerConfiguration_2 {*}$jctorArgs]
                next 
                my initFields_EmailServerConfiguration
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs account password server
                lappend jctorCalls [list jctor_EmailServerConfiguration_3 {*}$jctorArgs]
                next 
                my initFields_EmailServerConfiguration
                break
            }
            ::error "No matching EmailServerConfiguration constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_EmailServerConfiguration_1 {} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget START] [self] [$commonStrings jget CONSTRUCTOR]
        }
        my setSmtpServer [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    
    method jctor_EmailServerConfiguration_2 {hashMap} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget START] [self] "EmailServerConfiguration(HashMap)"
        }
        my setAccountName [$hashMap get [::EmailServerConfigurationData::staticGet_ACCOUNT]]
        my setPassword [$hashMap get [::EmailServerConfigurationData::staticGet_PASSWORD]]
        my setSmtpServer [$hashMap get [::EmailServerConfigurationData::staticGet_SERVER]]
        my log
    }
    
    method jctor_EmailServerConfiguration_3 {account password server} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget START] [self] "EmailServerConfiguration(HashMap)"
        }
        my setAccountName $account
        my setPassword $password
        my setSmtpServer $server
        my log
    }
    

    method setSmtpServer {value} {
        my jset smtpServer $value
    }
    

    method getSmtpServer {} {
        return [my jget smtpServer]
    }
    

    method getAccountName {} {
        return [my jget accountName]
    }
    

    method setAccountName {accountName} {
        my jset accountName $accountName
    }
    

    method getPassword {} {
        return [my jget password]
    }
    

    method setPassword {password} {
        my jset password $password
    }
    

    method log {} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            [my jget logUtil] putF [jstr [self]] [self] "EmailServerConfiguration"
        }
    }
    

    method toString {} {
        return [string cat [string cat [string cat [string cat [string cat [string cat "Email Server Configuration:\n" "Smtp Server: \n"] [jstr [my getSmtpServer]]] "\nAccount Name: "] [jstr [my getAccountName]]] "\nPassword: "] [jstr [my getPassword]]]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration} ::EmailServerConfiguration {::EmailServerConfigurationInterface}

namespace eval ::EmailServerConfiguration {
}


