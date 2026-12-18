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

if {[info object isa class ::MultipartRequestParamsData]} {
    oo::define ::MultipartRequestParamsData superclass ::JObject
} else {
oo::class create ::MultipartRequestParamsData {
    superclass ::JObject
}
}

oo::define ::MultipartRequestParamsData {
    method initDefaults_MultipartRequestParamsData {} {
    }
    method initFields_MultipartRequestParamsData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.MultipartRequestParamsData} ::MultipartRequestParamsData

namespace eval ::MultipartRequestParamsData {
    variable HASHMAPValue {}
    variable HASHMAPSet 0
    proc staticGet_HASHMAP {} {
        variable HASHMAPValue
        variable HASHMAPSet
        if {!$HASHMAPSet} {
            set HASHMAPSet 1
            set HASHMAPValue "MULTIPART_REQUEST_HASHMAP"
        }
        return $HASHMAPValue
    }
    proc staticSet_HASHMAP {value} {
        variable HASHMAPValue
        variable HASHMAPSet
        set HASHMAPSet 1
        set HASHMAPValue $value
    }
}


