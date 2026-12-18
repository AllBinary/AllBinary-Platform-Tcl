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

if {[info object isa class ::FtpConfigurationView]} {
    oo::define ::FtpConfigurationView superclass ::JObject
} else {
oo::class create ::FtpConfigurationView {
    superclass ::JObject
}
}

oo::define ::FtpConfigurationView {
    method initDefaults_FtpConfigurationView {} {
        my variable ftpConfigurationInterface
        set ftpConfigurationInterface {}
    }
    method initFields_FtpConfigurationView {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_FtpConfigurationView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_FtpConfigurationView_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {FtpConfigurationInterface}]} {
                lassign $jctorArgs ftpConfigurationInterface
                lappend jctorCalls [list jctor_FtpConfigurationView_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching FtpConfigurationView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_FtpConfigurationView_1 {node} {
        my setFtpConfigurationInterface [::FtpConfiguration new]
        set chileNodeList [$node getChildNodes]
        set server [::DomNodeHelper::getTextNodeValue [::FtpConfigurationData::staticGet_SERVER] $chileNodeList]
        [my getFtpConfigurationInterface] setServer $server
        set userName [::DomNodeHelper::getTextNodeValue [::FtpConfigurationData::staticGet_USERNAME] $chileNodeList]
        [my getFtpConfigurationInterface] setUserName $userName
        set password [::DomNodeHelper::getTextNodeValue [::FtpConfigurationData::staticGet_PASSWORD] $chileNodeList]
        [my getFtpConfigurationInterface] setPassword $password
        set path [::DomNodeHelper::getTextNodeValue [::FtpConfigurationData::staticGet_PATH] $chileNodeList]
        [my getFtpConfigurationInterface] setPath $path
    }
    
    method jctor_FtpConfigurationView_2 {ftpConfigurationInterface} {
        my setFtpConfigurationInterface $ftpConfigurationInterface
    }
    

    method toXmlNode {document} {
        set ftpConfigurationMapping [::FtpConfigurationMapping new [my getFtpConfigurationInterface]]
        set hashMap [$ftpConfigurationMapping toHashMap]
        set node [::ModDomHelper::createNameValueNodes $document [::FtpConfigurationData::staticGet_NAME] $hashMap]
        return $node
    }
    

    method getFtpConfigurationInterface {} {
        return [my jget ftpConfigurationInterface]
    }
    

    method setFtpConfigurationInterface {ftpConfigurationInterface} {
        my jset ftpConfigurationInterface $ftpConfigurationInterface
    }
}
jregisterclass {org.allbinary.logic.communication.ftp.configuration.FtpConfigurationView} ::FtpConfigurationView {::DomNodeInterface}

namespace eval ::FtpConfigurationView {
}


