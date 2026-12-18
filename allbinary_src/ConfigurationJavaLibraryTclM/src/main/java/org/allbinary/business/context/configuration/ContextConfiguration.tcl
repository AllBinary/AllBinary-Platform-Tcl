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
# package org.allbinary.business.context.configuration

if {[info object isa class ::ContextConfiguration]} {
    oo::define ::ContextConfiguration superclass ::JObject
} else {
oo::class create ::ContextConfiguration {
    superclass ::JObject
}
}

oo::define ::ContextConfiguration {
    method initDefaults_ContextConfiguration {} {
        my variable logUtil commonStrings emailServerConfigurationInterface
        set logUtil {}
        set commonStrings {}
        set emailServerConfigurationInterface {}
    }
    method initFields_ContextConfiguration {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_ContextConfiguration
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_ContextConfiguration_1 {*}$jctorArgs]
                next 
                my initFields_ContextConfiguration
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_ContextConfiguration_2 {*}$jctorArgs]
                next 
                my initFields_ContextConfiguration
                break
            }
            ::error "No matching ContextConfiguration constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_ContextConfiguration_1 {} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "ContextConfiguration"
        my setEmailServerConfigurationInterface [::EmailServerConfiguration new]
    }
    
    method jctor_ContextConfiguration_2 {hashMap} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "ContextConfiguration(HashMap)"
        my setEmailServerConfigurationInterface [::EmailServerConfiguration new $hashMap]
    }
    

    method getEmailServerConfigurationInterface {} {
        return [my jget emailServerConfigurationInterface]
    }
    

    method setEmailServerConfigurationInterface {emailServerConfigurationInterface} {
        my jset emailServerConfigurationInterface $emailServerConfigurationInterface
    }
}
jregisterclass {org.allbinary.business.context.configuration.ContextConfiguration} ::ContextConfiguration {::ContextConfigurationInterface}

namespace eval ::ContextConfiguration {
}


