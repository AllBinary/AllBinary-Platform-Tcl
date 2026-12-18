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
# package org.allbinary.input.automation.module.generic.configuration.profile

if {[info object isa class ::GenericProfiles]} {
    oo::define ::GenericProfiles superclass ::JObject
} else {
oo::class create ::GenericProfiles {
    superclass ::JObject
}
}

oo::define ::GenericProfiles {
    method initDefaults_GenericProfiles {} {
        my variable logUtil hashMap profilesDefaultListModelHelper fileName
        set logUtil {}
        set hashMap {}
        set profilesDefaultListModelHelper {}
        set fileName {}
    }
    method initFields_GenericProfiles {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {fileName} {
        my initDefaults_GenericProfiles
        next
        my initFields_GenericProfiles
        my jset fileName $fileName
        my jset profilesDefaultListModelHelper [::DefaultListModelHelper new]
        my jset hashMap [[::StdUtil::getInstance] createHashMap]
        if {[[::File new $fileName] isFile]} {
            set bytes [jarray 100000 0 {BYTE}]
            set idFile [::FileInputStream new $fileName]
            set length [$idFile read $bytes]
            set data [jstringfrom $bytes]
            set endIndex [jstringfind $data [jchar [scan ">" %c]] last]
            set document [::DomDocumentHelper::create [jsubstring $data 0 [jint [expr {$endIndex + 1}]]]]
            set nodeList [$document getElementsByTagName [::GenericProfilesData::staticGet_NAME]]
            [my jget logUtil] putF [string cat "Number Of Profiles Specified: " [jstr [$nodeList getLength]]] [self] "Contructor"
            if {[expr {$nodeList ne {}}]} {
                my initProfiles [$nodeList item 0]
            } else {
                ::error [jexception Exception [string cat [::GenericProfileActionData::staticGet_NAME] " Name Node Node Children"]]
            }
            [my jget logUtil] putF [string cat [string cat "Loaded: " [jstr [[my jget hashMap] size]]] " Configuration Profile Actions"] [self] "Contructor"
        } else {
            [my jget logUtil] putF [string cat "No Generic Profile: " $fileName] [self] "Contructor"
        }
        [my getDefaultListModelHelper] initDefaultModelList
    }
    

    method initProfiles {node} {
        set nodeList [$node getChildNodes]
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set profileNameNode [$nodeList item $index]
            if {[expr {[[$profileNameNode getNodeName] compareTo [::GenericProfileData::staticGet_NAME]] == 0}]} {
                set genericProfile [::GenericProfile new $profileNameNode]
                [my jget hashMap] put [$genericProfile getName] $genericProfile
                [my getDefaultListModelHelper] add [$genericProfile getName]
            }
        }
    }
    

    method getDefaultListModelHelper {} {
        return [my jget profilesDefaultListModelHelper]
    }
    

    method get {name} {
        my variable hashMap
        set genericProfile [$hashMap get $name]
        if {[expr {$genericProfile eq {}}]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [string cat [string cat [string cat "No Generic Profile Named: " $name] " availability was: "] [jstr $hashMap]] [self] [$commonStrings jget GET]
        }
        return $genericProfile
    }
    

    method add {name} {
        [my jget hashMap] put $name [::GenericProfile new $name]
        [my getDefaultListModelHelper] add $name
        [my getDefaultListModelHelper] initDefaultModelList
        my save
    }
    

    method remove {name} {
        [my jget hashMap] remove $name
        [my getDefaultListModelHelper] remove $name
        [my getDefaultListModelHelper] initDefaultModelList
        my save
    }
    

    method toXmlNode {document} {
        my variable hashMap
        set node [$document createElement [::GenericProfilesData::staticGet_NAME]]
        set set [$hashMap keySet]
        set nameArray [$set toArray]
        set size [$nameArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set genericProfile [$hashMap get [$nameArray get $index]]
            $node appendChild [$genericProfile toXmlNode $document]
        }
        return $node
    }
    

    method toXmlDoc {} {
        set document [::DomDocumentHelper::create]
        set node [my toXmlNode $document]
        $document appendChild $node
        return $document
    }
    

    method save {} {
        set idFile [::FileOutputStream new [my jget fileName]]
        set idOutData [::DataOutputStream new $idFile]
        set documentString [::XmlDocumentHelper::toString1 [my toXmlDoc]]
        $idOutData writeBytes $documentString
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles} ::GenericProfiles {::DomNodeInterface ::DomDocumentMappingInterface}

namespace eval ::GenericProfiles {
    variable DEFAULT_PROFILES_PATHValue {}
    variable DEFAULT_PROFILES_PATHSet 0
    proc staticGet_DEFAULT_PROFILES_PATH {} {
        variable DEFAULT_PROFILES_PATHValue
        variable DEFAULT_PROFILES_PATHSet
        if {!$DEFAULT_PROFILES_PATHSet} {
            set DEFAULT_PROFILES_PATHSet 1
            set DEFAULT_PROFILES_PATHValue "./modules/configs/profiles/"
        }
        return $DEFAULT_PROFILES_PATHValue
    }
    proc staticSet_DEFAULT_PROFILES_PATH {value} {
        variable DEFAULT_PROFILES_PATHValue
        variable DEFAULT_PROFILES_PATHSet
        set DEFAULT_PROFILES_PATHSet 1
        set DEFAULT_PROFILES_PATHValue $value
    }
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
    variable DEFAULT_FILEValue {}
    variable DEFAULT_FILESet 0
    proc staticGet_DEFAULT_FILE {} {
        variable DEFAULT_FILEValue
        variable DEFAULT_FILESet
        if {!$DEFAULT_FILESet} {
            set DEFAULT_FILESet 1
            set DEFAULT_FILEValue [string cat [::GenericProfiles::staticGet_DEFAULT_PROFILES_PATH] "profiles.xml"]
        }
        return $DEFAULT_FILEValue
    }
    proc staticSet_DEFAULT_FILE {value} {
        variable DEFAULT_FILEValue
        variable DEFAULT_FILESet
        set DEFAULT_FILESet 1
        set DEFAULT_FILEValue $value
    }
}


