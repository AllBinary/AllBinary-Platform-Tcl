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
# package org.allbinary.logic.system.loader

if {[info object isa class ::NativeLibraryHelperWrapper]} {
    oo::define ::NativeLibraryHelperWrapper superclass ::JObject
} else {
oo::class create ::NativeLibraryHelperWrapper {
    superclass ::JObject
}
}

oo::define ::NativeLibraryHelperWrapper {
    method initDefaults_NativeLibraryHelperWrapper {} {
        my variable libraryName loader anyType
        set libraryName {}
        set loader {}
        set anyType {}
    }
    method initFields_NativeLibraryHelperWrapper {} {
        
        
        
        return
    }
    
    constructor {libraryName} {
        my initDefaults_NativeLibraryHelperWrapper
        next
        my setLibraryName $libraryName
    }
    

    method load {} {
        my variable loader anyType
        set params [jarray 1 {} {ClassOrInterfaceType}]
        $params set 0 [my getLibraryName]
        set classes [jarray 1 {} {ClassOrInterfaceType}]
        $classes set 0 [jclassname [my getLibraryName]]
        my jset loader [::NativeLibraryClassLoader new [::ClassLoader::getSystemClassLoader]]
        set myClass [$loader loadClass "dynamic.NativeLibraryHelper"]
        set constructor [$myClass getConstructor $classes]
        my jset anyType [$constructor newInstance $params]
        set commonStrings [::CommonStrings::getInstance]
        set method [[jclassname $anyType] getMethod [$commonStrings jget LOAD] {}]
        $method invoke $anyType {}
    }
    

    method unload {} {
        my jset anyType {}
        my jset loader {}
        ::System::gc
        ::System::gc
    }
    

    method toString {} {
        return [string cat "Library: " [jstr [my getLibraryName]]]
    }
    

    method getLibraryName {} {
        return [my jget libraryName]
    }
    

    method setLibraryName {libraryName} {
        my jset libraryName $libraryName
    }
}
jregisterclass {org.allbinary.logic.system.loader.NativeLibraryHelperWrapper} ::NativeLibraryHelperWrapper

namespace eval ::NativeLibraryHelperWrapper {
}


