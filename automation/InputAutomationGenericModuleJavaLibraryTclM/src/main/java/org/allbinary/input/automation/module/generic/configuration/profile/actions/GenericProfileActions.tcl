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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

if {[info object isa class ::GenericProfileActions]} {
    oo::define ::GenericProfileActions superclass ::JObject
} else {
oo::class create ::GenericProfileActions {
    superclass ::JObject
}
}

oo::define ::GenericProfileActions {
    method initDefaults_GenericProfileActions {} {
        my variable logUtil commonFileStrings name genericProfileActionsJPanel actionsDefaultListModelHelper hashMap
        set logUtil {}
        set commonFileStrings {}
        set name {}
        set genericProfileActionsJPanel {}
        set actionsDefaultListModelHelper {}
        set hashMap {}
    }
    method initFields_GenericProfileActions {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonFileStrings [::CommonDataFileStrings::getInstance]
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_GenericProfileActions
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs genericProfileActionsJPanel name
                lappend jctorCalls [list jctor_GenericProfileActions_1 {*}$jctorArgs]
                next 
                my initFields_GenericProfileActions
                break
            }
            if {[llength $jctorArgs] == 3 && [joverload $jctorArgs {GenericProfileActionsJPanel AbPath String}]} {
                lassign $jctorArgs genericProfileActionsJPanel abPath name
                lappend jctorCalls [list jctor_GenericProfileActions_2 {*}$jctorArgs]
                next 
                my initFields_GenericProfileActions
                break
            }
            if {[llength $jctorArgs] == 3 && [joverload $jctorArgs {GenericProfileActionsJPanel FileInputStream String}]} {
                lassign $jctorArgs genericProfileActionsJPanel fileInputStream name
                lappend jctorCalls [list jctor_GenericProfileActions_3 {*}$jctorArgs]
                next 
                my initFields_GenericProfileActions
                break
            }
            ::error "No matching GenericProfileActions constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_GenericProfileActions_1 {genericProfileActionsJPanel name} {
        my setName $name
        my init $genericProfileActionsJPanel
        my load
    }
    
    method jctor_GenericProfileActions_2 {genericProfileActionsJPanel abPath name} {
        my setName $name
        my init $genericProfileActionsJPanel
        my load
    }
    
    method jctor_GenericProfileActions_3 {genericProfileActionsJPanel fileInputStream name} {
        my setName $name
        my init $genericProfileActionsJPanel
        my fileInit $fileInputStream
    }
    

    method init {genericProfileActionsJPanel} {
        my setGenericProfileActionsJPanel $genericProfileActionsJPanel
        my jset actionsDefaultListModelHelper [::DefaultListModelHelper new]
        my setHashMap [::HashMap new]
    }
    

    method save {} {
        set idFile [::FileOutputStream new [string cat [string cat [::GenericProfileActions::staticGet_DEFAULT_PROFILE_ACTIONS_PATH] [my getName]] [[my jget commonFileStrings] jget _XML]]]
        set idOutData [::DataOutputStream new $idFile]
        $idOutData writeBytes [::XmlDocumentHelper::toString1 [my toXmlDoc]]
    }
    

    method getFile {name} {
        set fileName [string cat [string cat [::GenericProfileActions::staticGet_DEFAULT_PROFILE_ACTIONS_PATH] $name] [[my jget commonFileStrings] jget _XML]]
        return [::File new $fileName]
    }
    

    method load {} {
        set file [my getFile [my getName]]
        if {[$file isFile]} {
            set idFile [::FileInputStream new $file]
            my fileInit $idFile
        } else {
            [my jget logUtil] putF [string cat "No Profile: " [jstr [$file getAbsolutePath]]] [self] "Contructor"
        }
    }
    

    method fileInit {fileInputStream} {
        my variable logUtil
        set bytes [jarray 100000 0 {BYTE}]
        set length [$fileInputStream read $bytes]
        set data [jstringfrom $bytes]
        set endIndex [jstringfind $data [jchar [scan ">" %c]] last]
        set document [::DomDocumentHelper::create [jsubstring $data 0 [jint [expr {$endIndex + 1}]]]]
        set nameNodeList [$document getElementsByTagName [::GenericProfileActionsData::staticGet_NAME]]
        $logUtil putF [string cat "Number Of Profiles Specified: " [jstr [$nameNodeList getLength]]] [self] "Contructor"
        for {set index 0} {[expr {$index < [$nameNodeList getLength]}]} {jpostincr index 1} {
            set node [$nameNodeList item $index]
            set nodeList [$node getChildNodes]
            if {[expr {$nodeList ne {}}]} {
                my initActions $nodeList
            } else {
                ::error [jexception Exception [string cat [::GenericProfileActionData::staticGet_NAME] " Name Node Node Children"]]
            }
        }
        $logUtil putF [string cat [string cat "Loaded: " [jstr [[my getHashMap] size]]] " Configuration Profile Action(s)"] [self] "Contructor"
        [my getDefaultListModelHelper] initDefaultModelList
    }
    

    method initActions {nodeList} {
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set actionNode [$nodeList item $index]
            if {[expr {$actionNode ne {}}]} {
                set genericConfigurationProfileAction [::GenericProfileAction new [[my getGenericProfileActionsJPanel] getGenericProfileActionJPanel] $actionNode]
                [my getHashMap] put [$genericConfigurationProfileAction getName] $genericConfigurationProfileAction
                [my getDefaultListModelHelper] add [$genericConfigurationProfileAction getName]
            } else {
                ::error [jexception Exception [string cat [::GenericProfileActionData::staticGet_NAME] " Node Null"]]
            }
        }
    }
    

    method getDefaultListModelHelper {} {
        return [my jget actionsDefaultListModelHelper]
    }
    

    method getAction {string} {
        return [[my getHashMap] get $string]
    }
    

    method add {name} {
        set genericProfileAction [::GenericProfileAction new $name]
        [my getHashMap] put [$genericProfileAction getName] $genericProfileAction
        [my getDefaultListModelHelper] add [$genericProfileAction getName]
        [my getDefaultListModelHelper] initDefaultModelList
        my save
    }
    

    method remove {name} {
        [my getHashMap] remove $name
        [my getDefaultListModelHelper] remove $name
        [my getDefaultListModelHelper] initDefaultModelList
        my save
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        [my jget logUtil] putF [string cat "HashMap: " [jstr $hashMap]] [self] "toHashMap()"
        return $hashMap
    }
    

    method toXmlNode {document} {
        set node [$document createElement [::GenericProfileActionsData::staticGet_NAME]]
        set set [[my getHashMap] keySet]
        set actionNameArray [$set toArray]
        set size [$actionNameArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextActionName [$actionNameArray get $index]
            set nextGenericProfileAction [my getAction $nextActionName]
            $node appendChild [$nextGenericProfileAction toXmlNode $document]
        }
        return $node
    }
    

    method toXmlDoc {} {
        set document [::DomDocumentHelper::create]
        set node [my toXmlNode $document]
        $document appendChild $node
        return $document
    }
    

    method getGenericProfileActionsJPanel {} {
        return [my jget genericProfileActionsJPanel]
    }
    

    method setGenericProfileActionsJPanel {genericProfileActionsJPanel} {
        my jset genericProfileActionsJPanel $genericProfileActionsJPanel
    }
    

    method getHashMap {} {
        return [my jget hashMap]
    }
    

    method setHashMap {hashMap} {
        my jset hashMap $hashMap
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method setName {name} {
        my jset name $name
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions} ::GenericProfileActions {::DomNodeInterface ::DomDocumentMappingInterface}

namespace eval ::GenericProfileActions {
    variable DEFAULT_PROFILE_ACTIONS_PATHValue {}
    variable DEFAULT_PROFILE_ACTIONS_PATHSet 0
    proc staticGet_DEFAULT_PROFILE_ACTIONS_PATH {} {
        variable DEFAULT_PROFILE_ACTIONS_PATHValue
        variable DEFAULT_PROFILE_ACTIONS_PATHSet
        if {!$DEFAULT_PROFILE_ACTIONS_PATHSet} {
            set DEFAULT_PROFILE_ACTIONS_PATHSet 1
            set DEFAULT_PROFILE_ACTIONS_PATHValue [string cat [::GenericProfiles::staticGet_DEFAULT_PROFILES_PATH] "actions/"]
        }
        return $DEFAULT_PROFILE_ACTIONS_PATHValue
    }
    proc staticSet_DEFAULT_PROFILE_ACTIONS_PATH {value} {
        variable DEFAULT_PROFILE_ACTIONS_PATHValue
        variable DEFAULT_PROFILE_ACTIONS_PATHSet
        set DEFAULT_PROFILE_ACTIONS_PATHSet 1
        set DEFAULT_PROFILE_ACTIONS_PATHValue $value
    }
}


