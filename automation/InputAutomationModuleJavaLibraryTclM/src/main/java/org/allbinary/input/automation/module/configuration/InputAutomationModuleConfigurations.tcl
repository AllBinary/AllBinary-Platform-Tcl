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

if {[info object isa class ::InputAutomationModuleConfigurations]} {
    oo::define ::InputAutomationModuleConfigurations superclass ::JObject
} else {
oo::class create ::InputAutomationModuleConfigurations {
    superclass ::JObject
}
}

oo::define ::InputAutomationModuleConfigurations {
    method initDefaults_InputAutomationModuleConfigurations {} {
        my variable logUtil hashMap
        set logUtil {}
        set hashMap {}
    }
    method initFields_InputAutomationModuleConfigurations {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_InputAutomationModuleConfigurations
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {AbeClientInformationInterface File}]} {
                lassign $jctorArgs abeClientInformation file
                lappend jctorCalls [list jctor_InputAutomationModuleConfigurations_1 {*}$jctorArgs]
                next 
                my initFields_InputAutomationModuleConfigurations
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {AbeClientInformationInterface Document}]} {
                lassign $jctorArgs abeClientInformation document
                lappend jctorCalls [list jctor_InputAutomationModuleConfigurations_2 {*}$jctorArgs]
                next 
                my initFields_InputAutomationModuleConfigurations
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs inputAutomationModuleConfigurationList
                lappend jctorCalls [list jctor_InputAutomationModuleConfigurations_3 {*}$jctorArgs]
                next 
                my initFields_InputAutomationModuleConfigurations
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_InputAutomationModuleConfigurations_4 {*}$jctorArgs]
                next 
                my initFields_InputAutomationModuleConfigurations
                break
            }
            ::error "No matching InputAutomationModuleConfigurations constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_InputAutomationModuleConfigurations_1 {abeClientInformation file} {
        my setHashMap [::HashMap new]
        set bytes [jarray 100000 0 {BYTE}]
        set idFile [::FileInputStream new $file]
        set length [$idFile read $bytes]
        set data [jstringfrom $bytes]
        set endIndex [jstringfind $data [jchar [scan ">" %c]] last]
        set document [::DomDocumentHelper::create [jsubstring $data 0 [jint [expr {$endIndex + 1}]]]]
        set nodeList [$document getElementsByTagName [::NewInputAutomationModulesData::staticGet_NAME]]
        if {[expr {[$nodeList getLength] > 0}]} {
            set nameNodeList [$document getElementsByTagName [::InputAutomationModuleData::staticGet_NAME]]
            [my jget logUtil] putF [string cat "Number Of Module(s) Specified: " [jstr [$nameNodeList getLength]]] [self] "Contructor"
            for {set index 0} {[expr {$index < [$nameNodeList getLength]}]} {jpostincr index 1} {
                set node [$nameNodeList item $index]
                my add [::InputAutomationModuleConfiguration new $abeClientInformation $node]
            }
        }
    }
    
    method jctor_InputAutomationModuleConfigurations_2 {abeClientInformation document} {
        my setHashMap [::HashMap new]
        set nameNodeList [$document getElementsByTagName [::InputAutomationModuleData::staticGet_NAME]]
        [my jget logUtil] putF [string cat "Number Of Module(s) Specified: " [jstr [$nameNodeList getLength]]] [self] "Contructor"
        for {set index 0} {[expr {$index < [$nameNodeList getLength]}]} {jpostincr index 1} {
            set node [$nameNodeList item $index]
            my add [::InputAutomationModuleConfiguration new $abeClientInformation $node]
        }
    }
    
    method jctor_InputAutomationModuleConfigurations_3 {inputAutomationModuleConfigurationList} {
        my setHashMap [::HashMap new]
        set size [$inputAutomationModuleConfigurationList size]
        set inputAutomationModuleConfiguration {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set inputAutomationModuleConfiguration [$inputAutomationModuleConfigurationList get $index]
            my add $inputAutomationModuleConfiguration
        }
    }
    
    method jctor_InputAutomationModuleConfigurations_4 {} {
        my setHashMap [::HashMap new]
    }
    

    method add {inputAutomationModuleConfiguration} {
        [my getHashMap] put [$inputAutomationModuleConfiguration getClassName] $inputAutomationModuleConfiguration
    }
    

    method remove {inputAutomationModuleConfiguration} {
        [my getHashMap] remove [$inputAutomationModuleConfiguration getClassName]
    }
    

    method getHashMap {} {
        return [my jget hashMap]
    }
    

    method setHashMap {hashMap} {
        my jset hashMap $hashMap
    }
}
jregisterclass {org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations} ::InputAutomationModuleConfigurations

namespace eval ::InputAutomationModuleConfigurations {
}


