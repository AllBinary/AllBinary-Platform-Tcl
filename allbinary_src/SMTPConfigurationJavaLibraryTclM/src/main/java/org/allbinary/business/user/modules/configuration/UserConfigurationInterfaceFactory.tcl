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
# package org.allbinary.business.user.modules.configuration

if {[info object isa class ::UserConfigurationInterfaceFactory]} {
    oo::define ::UserConfigurationInterfaceFactory superclass ::JObject
} else {
oo::class create ::UserConfigurationInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::UserConfigurationInterfaceFactory {
    method initDefaults_UserConfigurationInterfaceFactory {} {
    }
    method initFields_UserConfigurationInterfaceFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
}
jregisterclass {org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory} ::UserConfigurationInterfaceFactory

namespace eval ::UserConfigurationInterfaceFactory {
    variable configurationNameValue {}
    variable configurationNameSet 0
    proc staticGet_configurationName {} {
        variable configurationNameValue
        variable configurationNameSet
        if {!$configurationNameSet} {
            set configurationNameSet 1
            set configurationNameValue "DefaultUserConfiguration"
        }
        return $configurationNameValue
    }
    proc staticSet_configurationName {value} {
        variable configurationNameValue
        variable configurationNameSet
        set configurationNameSet 1
        set configurationNameValue $value
    }
    proc getInstance {args} {
        if {[llength $args] == 1 && [joverload $args {Document}]} {return [getInstance_overload0 {*}$args]}
        if {[llength $args] == 1 && [joverload $args {UserRole}]} {return [getInstance_overload1 {*}$args]}
        if {[llength $args] == 0} {return [getInstance_overload2 {*}$args]}
        if {[llength $args] ni {1 1 0}} {::error [jexception NoSuchMethodError "getInstance with [llength $args] arguments"]}
        ::error "No matching overload for getInstance"
    }
    proc getInstance_overload0 {document} {
        set configurationNode [::DomSearchHelper::getNode [::UserConfigurationData::staticGet_NAME] [$document getChildNodes]]
        return [[::UserConfigurationView new $configurationNode] getUserConfigurationInterface]
    }
    proc getInstance_overload1 {userRole} {
        set abPath [::AbPath new [string cat [::URLGLOBALS::getMainPath] [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget USERCONFIGURATIONPATH]] [string cat [string cat [string cat [::UserConfigurationInterfaceFactory::staticGet_configurationName] [jstr $userRole]] [[::AbPathData::getInstance] jget EXTENSION_SEP]] [::UserConfigurationData::staticGet_UNCRYPTED_EXTENSION]]]
        set documentString [[::CryptFileReader new [::UserConfigurationData::staticGet_UNCRYPTED_EXTENSION] [::UserConfigurationData::staticGet_ENCRYPTED_EXTENSION]] get $abPath]
        set document [::DomDocumentHelper::create $documentString]
        return [::UserConfigurationInterfaceFactory::getInstance $document]
    }
    proc getInstance_overload2 {} {
        return [::UserConfiguration new]
    }
}


