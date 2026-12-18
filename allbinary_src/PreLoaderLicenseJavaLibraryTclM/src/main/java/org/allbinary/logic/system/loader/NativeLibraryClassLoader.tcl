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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ClassLoader}

if {[info object isa class ::NativeLibraryClassLoader]} {
    oo::define ::NativeLibraryClassLoader superclass ::ClassLoader
} else {
oo::class create ::NativeLibraryClassLoader {
    superclass ::ClassLoader
}
}

oo::define ::NativeLibraryClassLoader {
    method initDefaults_NativeLibraryClassLoader {} {
        my variable message
        set message {}
    }
    method initFields_NativeLibraryClassLoader {} {
        my jset message "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries"
        return
    }
    
    constructor {parent} {
        my initDefaults_NativeLibraryClassLoader
        next $parent
        my initFields_NativeLibraryClassLoader
    }
}
jregisterclass {org.allbinary.logic.system.loader.NativeLibraryClassLoader} ::NativeLibraryClassLoader

namespace eval ::NativeLibraryClassLoader {
}


