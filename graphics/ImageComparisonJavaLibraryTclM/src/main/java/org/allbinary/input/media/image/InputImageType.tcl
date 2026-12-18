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
# package org.allbinary.input.media.image

if {[info object isa class ::InputImageType]} {
    oo::define ::InputImageType superclass ::JObject
} else {
oo::class create ::InputImageType {
    superclass ::JObject
}
}

oo::define ::InputImageType {
    method initDefaults_InputImageType {} {
        my variable name index
        set name {}
        set index 0
    }
    method initFields_InputImageType {} {
        
        
        return
    }
    
    constructor {name index} {
        my initDefaults_InputImageType
        next
        my jset name $name
        my jset index $index
        [::InputImageType::staticGet_TYPE_VECTOR] add [self]
        [::InputImageType::staticGet_hashMap] put [my getName] [self]
    }
    

    method toString {} {
        return [string cat "ImageType: " [my getName]]
    }
    

    method getName {} {
        return [my jget name]
    }
    
    
    

    method getIndex {} {
        return [my jget index]
    }
}
jregisterclass {org.allbinary.input.media.image.InputImageType} ::InputImageType

namespace eval ::InputImageType {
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
    variable TYPE_VECTORValue {}
    variable TYPE_VECTORSet 0
    proc staticGet_TYPE_VECTOR {} {
        variable TYPE_VECTORValue
        variable TYPE_VECTORSet
        if {!$TYPE_VECTORSet} {
            set TYPE_VECTORSet 1
            set TYPE_VECTORValue [::BasicArrayListD new]
        }
        return $TYPE_VECTORValue
    }
    proc staticSet_TYPE_VECTOR {value} {
        variable TYPE_VECTORValue
        variable TYPE_VECTORSet
        set TYPE_VECTORSet 1
        set TYPE_VECTORValue $value
    }
    variable CAPTUREValue {}
    variable CAPTURESet 0
    proc staticGet_CAPTURE {} {
        variable CAPTUREValue
        variable CAPTURESet
        if {!$CAPTURESet} {
            set CAPTURESet 1
            set CAPTUREValue [::InputImageType new "Capture" 0]
        }
        return $CAPTUREValue
    }
    proc staticSet_CAPTURE {value} {
        variable CAPTUREValue
        variable CAPTURESet
        set CAPTURESet 1
        set CAPTUREValue $value
    }
    variable COMPARISONValue {}
    variable COMPARISONSet 0
    proc staticGet_COMPARISON {} {
        variable COMPARISONValue
        variable COMPARISONSet
        if {!$COMPARISONSet} {
            set COMPARISONSet 1
            set COMPARISONValue [::InputImageType new "Comparison" 1]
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
            set MOTIONValue [::InputImageType new "Motion" 2]
        }
        return $MOTIONValue
    }
    proc staticSet_MOTION {value} {
        variable MOTIONValue
        variable MOTIONSet
        set MOTIONSet 1
        set MOTIONValue $value
    }
    proc getInstance {imageTypeString} {
        return [[::InputImageType::staticGet_hashMap] get $imageTypeString]
    }
    proc getAllAsVector {} {
        return [::InputImageType::staticGet_TYPE_VECTOR]
    }
}


