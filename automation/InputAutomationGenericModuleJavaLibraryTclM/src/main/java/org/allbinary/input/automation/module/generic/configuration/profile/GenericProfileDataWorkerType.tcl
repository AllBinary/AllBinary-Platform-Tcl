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

if {[info object isa class ::GenericProfileDataWorkerType]} {
    oo::define ::GenericProfileDataWorkerType superclass ::JObject
} else {
oo::class create ::GenericProfileDataWorkerType {
    superclass ::JObject
}
}

oo::define ::GenericProfileDataWorkerType {
    method initDefaults_GenericProfileDataWorkerType {} {
        my variable name
        set name {}
    }
    method initFields_GenericProfileDataWorkerType {} {
        
        return
    }
    
    constructor {name} {
        my initDefaults_GenericProfileDataWorkerType
        next
        my setName $name
        [::GenericProfileDataWorkerType::staticGet_hashMap] put [my getName] [self]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method toXmlNode {document} {
        set node [::ModDomHelper::createTextNode $document [::GenericProfileDataWorkerData::staticGet_NAME] [my jget name]]
        return $node
    }
    

    method toString {} {
        return [string cat "GenericProfileDataWorkerType: " [my getName]]
    }
    
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType} ::GenericProfileDataWorkerType {::GenericProfileDataWorkerTypeInterface}

namespace eval ::GenericProfileDataWorkerType {
    variable hashMapValue {}
    variable hashMapSet 0
    proc staticGet_hashMap {} {
        variable hashMapValue
        variable hashMapSet
        if {!$hashMapSet} {
            set hashMapSet 1
            set hashMapValue [[::StdUtil::getInstance] createHashMap]
        }
        return $hashMapValue
    }
    proc staticSet_hashMap {value} {
        variable hashMapValue
        variable hashMapSet
        set hashMapSet 1
        set hashMapValue $value
    }
    variable SAVED_CAPTUREValue {}
    variable SAVED_CAPTURESet 0
    proc staticGet_SAVED_CAPTURE {} {
        variable SAVED_CAPTUREValue
        variable SAVED_CAPTURESet
        if {!$SAVED_CAPTURESet} {
            set SAVED_CAPTURESet 1
            set SAVED_CAPTUREValue [::SavedCaptureGenericProfileDataWorkerType::staticGet_SAVED_CAPTURE]
        }
        return $SAVED_CAPTUREValue
    }
    proc staticSet_SAVED_CAPTURE {value} {
        variable SAVED_CAPTUREValue
        variable SAVED_CAPTURESet
        set SAVED_CAPTURESet 1
        set SAVED_CAPTUREValue $value
    }
    variable SCREEN_CAPTUREValue {}
    variable SCREEN_CAPTURESet 0
    proc staticGet_SCREEN_CAPTURE {} {
        variable SCREEN_CAPTUREValue
        variable SCREEN_CAPTURESet
        if {!$SCREEN_CAPTURESet} {
            set SCREEN_CAPTURESet 1
            set SCREEN_CAPTUREValue [::GenericProfileDataWorkerType new [string cat "Screen " [[::InputImageType::staticGet_CAPTURE] getName]]]
        }
        return $SCREEN_CAPTUREValue
    }
    proc staticSet_SCREEN_CAPTURE {value} {
        variable SCREEN_CAPTUREValue
        variable SCREEN_CAPTURESet
        set SCREEN_CAPTURESet 1
        set SCREEN_CAPTUREValue $value
    }
    variable COMPARISONValue {}
    variable COMPARISONSet 0
    proc staticGet_COMPARISON {} {
        variable COMPARISONValue
        variable COMPARISONSet
        if {!$COMPARISONSet} {
            set COMPARISONSet 1
            set COMPARISONValue [::GenericProfileDataWorkerType new [[::InputImageType::staticGet_COMPARISON] getName]]
        }
        return $COMPARISONValue
    }
    proc staticSet_COMPARISON {value} {
        variable COMPARISONValue
        variable COMPARISONSet
        set COMPARISONSet 1
        set COMPARISONValue $value
    }
    variable MOTIONValue {}
    variable MOTIONSet 0
    proc staticGet_MOTION {} {
        variable MOTIONValue
        variable MOTIONSet
        if {!$MOTIONSet} {
            set MOTIONSet 1
            set MOTIONValue [::GenericProfileDataWorkerType new [[::InputImageType::staticGet_MOTION] getName]]
        }
        return $MOTIONValue
    }
    proc staticSet_MOTION {value} {
        variable MOTIONValue
        variable MOTIONSet
        set MOTIONSet 1
        set MOTIONValue $value
    }
    proc getInstance {node} {
        set name [::DomNodeHelper::getTextNodeValue $node]
        return [[::GenericProfileDataWorkerType::staticGet_hashMap] get $name]
    }
}


