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
# package org.allbinary.input.automation.configuration

#name="inputAutomationConfiguration", 
if {[info object isa class ::InputAutomationConfiguration]} {
    oo::define ::InputAutomationConfiguration superclass ::JObject
} else {
oo::class create ::InputAutomationConfiguration {
    superclass ::JObject
}
}

oo::define ::InputAutomationConfiguration {
    method initDefaults_InputAutomationConfiguration {} {
        my variable logUtil installed inputAutomationModuleConfigurationList
        set logUtil {}
        set installed false
        set inputAutomationModuleConfigurationList {}
    }
    method initFields_InputAutomationConfiguration {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_InputAutomationConfiguration
        next
        my initFields_InputAutomationConfiguration
    }
    
    

    method isInstalled {} {
        return [my jget installed]
    }
    

    method setInstalled {installed} {
        my jset installed $installed
        [my jget logUtil] putF [string cat "Installed: " [jstr $installed]] [self] "setIntalled"
    }
    

    method getInputAutomationModuleConfigurationList {} {
        return [my jget inputAutomationModuleConfigurationList]
    }
    

    method save {} {
        set document [::DomDocumentHelper::create]
        set file [::File new [::InputAutomationConfiguration::staticGet_FILENAME]]
        [::FileUtil::getInstance] copy [::AbPath new [$file getAbsolutePath] [[::StringUtil::getInstance] jget EMPTY_STRING]] [::AbPath new [string cat [$file getAbsolutePath] ".bak.xml"] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        set jaxbContext [::JAXBContext::newInstance {::InputAutomationConfiguration}]
        set marshaller [$jaxbContext createMarshaller]
        $marshaller setProperty [::Marshaller::staticGet_JAXB_FORMATTED_OUTPUT] true
        $marshaller marshal [self] $document
        ::DomDocumentFileHelper::save [::FileWrapperUtil::wrapFile $file] $document
    }
}
jregisterclass {org.allbinary.input.automation.configuration.InputAutomationConfiguration} ::InputAutomationConfiguration

namespace eval ::InputAutomationConfiguration {
    variable FILENAMEValue {}
    variable FILENAMESet 0
    proc staticGet_FILENAME {} {
        variable FILENAMEValue
        variable FILENAMESet
        if {!$FILENAMESet} {
            set FILENAMESet 1
            set FILENAMEValue "InputAutomationConfig.xml"
        }
        return $FILENAMEValue
    }
    proc staticSet_FILENAME {value} {
        variable FILENAMEValue
        variable FILENAMESet
        set FILENAMESet 1
        set FILENAMEValue $value
    }
    proc getFile {} {
        return [::File new [::InputAutomationConfiguration::staticGet_FILENAME]]
    }
}


