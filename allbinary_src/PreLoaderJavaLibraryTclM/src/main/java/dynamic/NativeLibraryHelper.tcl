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
# package dynamic

if {[info object isa class ::NativeLibraryHelper]} {
    oo::define ::NativeLibraryHelper superclass ::JObject
} else {
oo::class create ::NativeLibraryHelper {
    superclass ::JObject
}
}

oo::define ::NativeLibraryHelper {
    method initDefaults_NativeLibraryHelper {} {
        my variable library
        set library {}
    }
    method initFields_NativeLibraryHelper {} {
        
        return
    }
    
    constructor {library} {
        my initDefaults_NativeLibraryHelper
        next
        my jset library $library
    }
    

    method load {} {
        ::System::loadLibrary [my jget library]
    }
}
jregisterclass {dynamic.NativeLibraryHelper} ::NativeLibraryHelper

namespace eval ::NativeLibraryHelper {
}


