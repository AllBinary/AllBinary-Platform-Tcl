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
# package org.allbinary.logic.communication.http.request

if {[info object isa class ::HttpRequestUtil]} {
    oo::define ::HttpRequestUtil superclass ::JObject
} else {
oo::class create ::HttpRequestUtil {
    superclass ::JObject
}
}

oo::define ::HttpRequestUtil {
    method initDefaults_HttpRequestUtil {} {
    }
    method initFields_HttpRequestUtil {} {
        return
    }
    
    
    constructor {} {
        next
    }
    

    method getLastSeparatorIndex {requestPath} {
        set beginIndex [jstringfind $requestPath [[::AbPathData::getInstance] jget SEPARATOR] last]
        if {[expr {$beginIndex < 0}]} {
            set beginIndex [jstringfind $requestPath "\\" last]
        }
        return $beginIndex
    }
    

    method generateFileName {requestPath} {
        set beginIndex [my getLastSeparatorIndex $requestPath]
        if {[expr {$beginIndex < 0}]} {
            return $requestPath
        } else {
            return [jsubstring $requestPath [jint [expr {$beginIndex + 1}]]]
        }
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.HttpRequestUtil} ::HttpRequestUtil

namespace eval ::HttpRequestUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HttpRequestUtil new]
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
        return [::HttpRequestUtil::staticGet_instance]
    }
}


