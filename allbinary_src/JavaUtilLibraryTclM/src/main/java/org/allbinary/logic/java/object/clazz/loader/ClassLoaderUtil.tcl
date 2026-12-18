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
# package org.allbinary.logic.java.anyType.clazz.loader

if {[info object isa class ::ClassLoaderUtil]} {
    oo::define ::ClassLoaderUtil superclass ::JObject
} else {
oo::class create ::ClassLoaderUtil {
    superclass ::JObject
}
}

oo::define ::ClassLoaderUtil {
    method initDefaults_ClassLoaderUtil {} {
    }
    method initFields_ClassLoaderUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.java.anyType.clazz.loader.ClassLoaderUtil} ::ClassLoaderUtil

namespace eval ::ClassLoaderUtil {
    proc getName {anyType} {
        set classLoader [::ClassLoader::getSystemClassLoader]
        if {[expr {$classLoader ne {}}]} {
            return [string cat "ClassLoader: " [jclassname $classLoader]]
        }
        ::error [jexception Exception "Unable to get ClassLoader"]
    }
}


