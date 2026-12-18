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
# package org.allbinary.logic.communication.smtp.info
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEmailInfo}

if {[info object isa class ::AdminEmailInfo]} {
    oo::define ::AdminEmailInfo superclass ::BasicEmailInfo
} else {
oo::class create ::AdminEmailInfo {
    superclass ::BasicEmailInfo
}
}

oo::define ::AdminEmailInfo {
    method initDefaults_AdminEmailInfo {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_AdminEmailInfo {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {subject textBody} {
        my initDefaults_AdminEmailInfo
        next $subject $textBody
        my initFields_AdminEmailInfo
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget START] [self] [$commonStrings jget CONSTRUCTOR]
        }
        my init
    }
    

    method init {} {
        set adminConfigurationInterface [::AdminConfiguration new]
        set contextConfigurationInterface [$adminConfigurationInterface getContextConfigurationInterface]
        set emailServerConfigurationInterface [$contextConfigurationInterface getEmailServerConfigurationInterface]
        my setEmailServerConfigurationInterface $emailServerConfigurationInterface
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.info.AdminEmailInfo} ::AdminEmailInfo

namespace eval ::AdminEmailInfo {
}


