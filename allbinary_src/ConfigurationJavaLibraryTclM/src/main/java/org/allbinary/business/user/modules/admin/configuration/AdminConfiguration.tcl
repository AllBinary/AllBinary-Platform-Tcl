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
# package org.allbinary.business.user.modules.admin.configuration

if {[info object isa class ::AdminConfiguration]} {
    oo::define ::AdminConfiguration superclass ::JObject
} else {
oo::class create ::AdminConfiguration {
    superclass ::JObject
}
}

oo::define ::AdminConfiguration {
    method initDefaults_AdminConfiguration {} {
        my variable logUtil commonStrings contextConfigurationInterface
        set logUtil {}
        set commonStrings {}
        set contextConfigurationInterface {}
    }
    method initFields_AdminConfiguration {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_AdminConfiguration
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_AdminConfiguration_1 {*}$jctorArgs]
                next 
                my initFields_AdminConfiguration
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HttpServletRequest}]} {
                lassign $jctorArgs request
                lappend jctorCalls [list jctor_AdminConfiguration_2 {*}$jctorArgs]
                next 
                my initFields_AdminConfiguration
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs storeHashMap
                lappend jctorCalls [list jctor_AdminConfiguration_3 {*}$jctorArgs]
                next 
                my initFields_AdminConfiguration
                break
            }
            ::error "No matching AdminConfiguration constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_AdminConfiguration_1 {} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my jset contextConfigurationInterface [[::ContextConfigurationInterfaceFactory::getInstance] getInstance [::AdminConfigurationData::staticGet_CONTEXTNAME]]
    }
    
    method jctor_AdminConfiguration_2 {request} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my getFormData [[::RequestParams new $request] toHashMap]
    }
    
    method jctor_AdminConfiguration_3 {storeHashMap} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my getFormData $storeHashMap
    }
    

    method getFormData {storeHashMap} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "getFormData"
        my setContextConfigurationInterface [::ContextConfiguration new $storeHashMap]
    }
    

    method write {} {
        set contextConfigurationDomDocumentMapping [::ContextConfigurationDomDocumentMapping new [my getContextConfigurationInterface]]
        set cryptFileWriter [::CryptFileWriter new [[::ContextConfigurationData::getInstance] jget UNCRYPTED_EXTENSION] [[::ContextConfigurationData::getInstance] jget ENCRYPTED_EXTENSION]]
        $cryptFileWriter write [::ContextConfigurationPathUtil::getAbPath [::AdminConfigurationData::staticGet_CONTEXTNAME]] [$contextConfigurationDomDocumentMapping toXmlDoc]
    }
    

    method getContextConfigurationInterface {} {
        return [my jget contextConfigurationInterface]
    }
    

    method setContextConfigurationInterface {contextConfigurationInterface} {
        my jset contextConfigurationInterface $contextConfigurationInterface
    }
}
jregisterclass {org.allbinary.business.user.modules.admin.configuration.AdminConfiguration} ::AdminConfiguration {::AdminConfigurationInterface}

namespace eval ::AdminConfiguration {
}


