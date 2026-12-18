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
# package org.allbinary.servlet

if {[info object isa class ::BlisketServletUtil]} {
    oo::define ::BlisketServletUtil superclass ::JObject
} else {
oo::class create ::BlisketServletUtil {
    superclass ::JObject
}
}

oo::define ::BlisketServletUtil {
    method initDefaults_BlisketServletUtil {} {
    }
    method initFields_BlisketServletUtil {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method init {request} {
        set urlGlobals [::AppUrlGlobals new]
        $urlGlobals setWebappPath [[$request getServletContext] getRealPath [[::AbPathData::getInstance] jget SEPARATOR]]
        ::URLGLOBALS::init $urlGlobals
        ::WebappClassLoaderInfo::setLoader [::ClassLoader::getSystemClassLoader]
    }
}
jregisterclass {org.allbinary.servlet.BlisketServletUtil} ::BlisketServletUtil

namespace eval ::BlisketServletUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BlisketServletUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::BlisketServletUtil::staticGet_instance]
    }
}


