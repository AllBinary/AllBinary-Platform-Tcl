# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.android

if {[info object isa class ::NullParcelable]} {
    oo::define ::NullParcelable superclass ::JObject
} else {
oo::class create ::NullParcelable {
    superclass ::JObject
}
}

oo::define ::NullParcelable {
    method initDefaults_NullParcelable {} {
    }
    method initFields_NullParcelable {} {
        return
    }

    constructor {} {
        next
    }
    

    method describeContents {} {
        ::error [jexception RuntimeException {}]
    }
    

    method writeToParcel {dest flags} {
    }
}
jregisterclass {org.allbinary.android.NullParcelable} ::NullParcelable {::Parcelable}

namespace eval ::NullParcelable {
    variable NULL_PARCELABLEValue {}
    variable NULL_PARCELABLESet 0
    proc staticGet_NULL_PARCELABLE {} {
        variable NULL_PARCELABLEValue
        variable NULL_PARCELABLESet
        if {!$NULL_PARCELABLESet} {
            set NULL_PARCELABLESet 1
            set NULL_PARCELABLEValue [::NullParcelable new]
        }
        return $NULL_PARCELABLEValue
    }
    proc staticSet_NULL_PARCELABLE {value} {
        variable NULL_PARCELABLEValue
        variable NULL_PARCELABLESet
        set NULL_PARCELABLESet 1
        set NULL_PARCELABLEValue $value
    }
}


