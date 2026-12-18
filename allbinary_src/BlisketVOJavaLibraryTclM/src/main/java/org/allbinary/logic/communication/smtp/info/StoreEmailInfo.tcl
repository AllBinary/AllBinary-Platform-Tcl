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

if {[info object isa class ::StoreEmailInfo]} {
    oo::define ::StoreEmailInfo superclass ::BasicEmailInfo
} else {
oo::class create ::StoreEmailInfo {
    superclass ::BasicEmailInfo
}
}

oo::define ::StoreEmailInfo {
    method initDefaults_StoreEmailInfo {} {
        my variable logUtil storeFrontInterface
        set logUtil {}
        set storeFrontInterface {}
    }
    method initFields_StoreEmailInfo {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {storeFrontInterface subject textBody} {
        my initDefaults_StoreEmailInfo
        next $subject $textBody
        my initFields_StoreEmailInfo
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget START] [self] [$commonStrings jget CONSTRUCTOR]
        }
        my jset storeFrontInterface $storeFrontInterface
        my init
    }
    

    method init {} {
        set contextConfigurationInterface [[my jget storeFrontInterface] getContextConfigurationInterface]
        set emailServerConfigurationInterface [$contextConfigurationInterface getEmailServerConfigurationInterface]
        my setEmailServerConfigurationInterface $emailServerConfigurationInterface
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.info.StoreEmailInfo} ::StoreEmailInfo

namespace eval ::StoreEmailInfo {
}


