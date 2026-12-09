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

if {[info object isa class ::WebappClassLoaderInfo]} {
    oo::define ::WebappClassLoaderInfo superclass ::JObject
} else {
oo::class create ::WebappClassLoaderInfo {
    superclass ::JObject
}
}

oo::define ::WebappClassLoaderInfo {
    method initDefaults_WebappClassLoaderInfo {} {
    }
    method initFields_WebappClassLoaderInfo {} {
        return
    }
    
    constructor {} {
        my initDefaults_WebappClassLoaderInfo
        next
        my initFields_WebappClassLoaderInfo
    }
    
    
}
jregisterclass {org.allbinary.logic.system.loader.WebappClassLoaderInfo} ::WebappClassLoaderInfo

namespace eval ::WebappClassLoaderInfo {
    variable classLoaderValue {}
    variable classLoaderSet 0
    proc staticGet_classLoader {} {
        variable classLoaderValue
        variable classLoaderSet
        if {!$classLoaderSet} {
            set classLoaderSet 1
            set classLoaderValue [[::NullUtil::getInstance] jget NULL_OBJECT]
        }
        return $classLoaderValue
    }
    proc staticSet_classLoader {value} {
        variable classLoaderValue
        variable classLoaderSet
        set classLoaderSet 1
        set classLoaderValue $value
    }
    proc setLoader {classLoader} {
        ::WebappClassLoaderInfo::staticSet_classLoader $classLoader
    }
    proc getLoader {} {
        return [::WebappClassLoaderInfo::staticGet_classLoader]
    }
}


