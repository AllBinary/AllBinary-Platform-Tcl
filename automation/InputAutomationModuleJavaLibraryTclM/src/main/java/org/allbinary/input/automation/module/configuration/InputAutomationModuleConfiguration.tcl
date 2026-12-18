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
# package org.allbinary.input.automation.module.configuration

if {[info object isa class ::InputAutomationModuleConfiguration]} {
    oo::define ::InputAutomationModuleConfiguration superclass ::JObject
} else {
oo::class create ::InputAutomationModuleConfiguration {
    superclass ::JObject
}
}

oo::define ::InputAutomationModuleConfiguration {
    method initDefaults_InputAutomationModuleConfiguration {} {
        my variable logUtil commonStrings className name inputAutomationModuleInterface
        set logUtil {}
        set commonStrings {}
        set className {}
        set name {}
        set inputAutomationModuleInterface {}
    }
    method initFields_InputAutomationModuleConfiguration {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_InputAutomationModuleConfiguration
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_InputAutomationModuleConfiguration_1 {*}$jctorArgs]
                next 
                my initFields_InputAutomationModuleConfiguration
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs abeClientInformation node
                lappend jctorCalls [list jctor_InputAutomationModuleConfiguration_2 {*}$jctorArgs]
                next 
                my initFields_InputAutomationModuleConfiguration
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs abeClientInformation name className
                lappend jctorCalls [list jctor_InputAutomationModuleConfiguration_3 {*}$jctorArgs]
                next 
                my initFields_InputAutomationModuleConfiguration
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs inputAutomationModuleInterface
                lappend jctorCalls [list jctor_InputAutomationModuleConfiguration_4 {*}$jctorArgs]
                next 
                my initFields_InputAutomationModuleConfiguration
                break
            }
            ::error "No matching InputAutomationModuleConfiguration constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_InputAutomationModuleConfiguration_1 {} {
    }
    
    method jctor_InputAutomationModuleConfiguration_2 {abeClientInformation node} {
        my init $abeClientInformation $node
    }
    
    method jctor_InputAutomationModuleConfiguration_3 {abeClientInformation name className} {
        my setName $name
        my setClassName $className
        my init $abeClientInformation
    }
    
    method jctor_InputAutomationModuleConfiguration_4 {inputAutomationModuleInterface} {
        my setInputAutomationModuleInterface $inputAutomationModuleInterface
        my setClassName [jclassname [my jget inputAutomationModuleInterface]]
    }
    
    method init {args} {
        if {[llength $args] == 2} {
            lassign $args abeClientInformation node
        my variable logUtil
        set nodeList [$node getChildNodes]
        if {[expr {$nodeList ne {}}]} {
            set classNameNode [::DomSearchHelper::getNode [::DynamicObjectData::staticGet_NAME] $nodeList]
            if {[expr {$classNameNode ne {}}]} {
                my setClassName [::DomNodeHelper::getTextNodeValue $classNameNode]
                my init $abeClientInformation
            } else {
                $logUtil putF "Class Node Null" [self] [[my jget commonStrings] jget INIT]
            }
        } else {
            $logUtil putF [string cat [::InputAutomationData::staticGet_NAME] " Node Has No Children"] [self] "Contructor"
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args abeClientInformation
        my variable logUtil commonStrings
        try {
            $logUtil putF [string cat "Name: " [my getName]] [self] [$commonStrings jget INIT]
            $logUtil putF [string cat "ClassName: " [my jget className]] [self] [$commonStrings jget INIT]
            my setInputAutomationModuleInterface [[[::AbeFactory::getInstance] getInstance] getInstance $abeClientInformation [my getClassName]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget INIT] $e
            ::error [jexception RuntimeException {}]
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method toDomNode {document} {
        set node [$document createElement [::InputAutomationModuleData::staticGet_NAME]]
        set classNameNode [::ModDomHelper::createTextNode $document [::DynamicObjectData::staticGet_NAME] [my getClassName]]
        $node appendChild $classNameNode
        return $node
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method setName {name} {
        [my jget logUtil] putF [string cat "Name: " $name] [self] "setName"
        my jset name $name
    }
    

    method getClassName {} {
        return [my jget className]
    }
    

    method setClassName {className} {
        [my jget logUtil] putF [string cat "ClassName : " $className] [self] "setClassName"
        my jset className $className
    }
    

    method getInputAutomationModuleInterface {} {
        return [my jget inputAutomationModuleInterface]
    }
    

    method setInputAutomationModuleInterface {inputAutomationModuleInterface} {
        [my jget logUtil] putF [string cat "InputAutomationModuleFactoryInterface : " [jstr $inputAutomationModuleInterface]] [self] "setInputAutomationModuleInterface"
        my jset inputAutomationModuleInterface $inputAutomationModuleInterface
        my setName [[my jget inputAutomationModuleInterface] getName]
    }
}
jregisterclass {org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration} ::InputAutomationModuleConfiguration

namespace eval ::InputAutomationModuleConfiguration {
}


