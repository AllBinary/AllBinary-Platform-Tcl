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

if {[info object isa class ::InputAutomationConfigurationFactory]} {
    oo::define ::InputAutomationConfigurationFactory superclass ::JObject
} else {
oo::class create ::InputAutomationConfigurationFactory {
    superclass ::JObject
}
}

oo::define ::InputAutomationConfigurationFactory {
    method initDefaults_InputAutomationConfigurationFactory {} {
        my variable logUtil inputAutomationConfiguration
        set logUtil {}
        set inputAutomationConfiguration {}
    }
    method initFields_InputAutomationConfigurationFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset inputAutomationConfiguration {}
        return
    }
    
    
    constructor {} {
        my initDefaults_InputAutomationConfigurationFactory
        next
        my initFields_InputAutomationConfigurationFactory
    }
    

    method init {abeClientInformation} {
        my variable inputAutomationConfiguration
        set logUtil [::LogUtil::getInstance]
        set commonStrings [::CommonStrings::getInstance]
        set INPUT_AUTOMATION_CONFIGURATION "InputAutomationConfiguration"
        set file [::InputAutomationConfiguration::getFile]
        if {[$file isFile]} {
            $logUtil putF "LoadingConfiguration" $INPUT_AUTOMATION_CONFIGURATION [$commonStrings jget INIT]
            set jaxbContext [::JAXBContext::newInstance {::InputAutomationConfiguration}]
            set unmarshaller [$jaxbContext createUnmarshaller]
            set root [$unmarshaller unmarshal [::StreamSource new [::FileInputStream new $file]] {::InputAutomationConfiguration}]
            my jset inputAutomationConfiguration [$root getValue]
            set inputAutomationModuleConfigurationList [$inputAutomationConfiguration getInputAutomationModuleConfigurationList]
            $logUtil putF [string cat [string cat [string cat "isInstalled: " [jstr [$inputAutomationConfiguration isInstalled]]] " inputAutomationModuleConfigurationList: "] [jstr $inputAutomationModuleConfigurationList]] $INPUT_AUTOMATION_CONFIGURATION [$commonStrings jget INIT]
            if {[expr {$inputAutomationModuleConfigurationList ne {}}]} {
                set size [$inputAutomationModuleConfigurationList size]
                set inputAutomationModuleConfiguration {}
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set inputAutomationModuleConfiguration [$inputAutomationModuleConfigurationList get $index]
                    $inputAutomationModuleConfiguration init $abeClientInformation
                }
            }
            $logUtil putF "LoadedConfiguration" $INPUT_AUTOMATION_CONFIGURATION [$commonStrings jget INIT]
        } else {
            $logUtil putF "New Configuration" $INPUT_AUTOMATION_CONFIGURATION [$commonStrings jget INIT]
            my jset inputAutomationConfiguration [::InputAutomationConfiguration new]
        }
    }
}
jregisterclass {org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory} ::InputAutomationConfigurationFactory

namespace eval ::InputAutomationConfigurationFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InputAutomationConfigurationFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::InputAutomationConfigurationFactory::staticGet_instance]
    }
}


