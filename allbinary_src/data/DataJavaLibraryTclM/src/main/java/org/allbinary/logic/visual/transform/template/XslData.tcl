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
# package org.allbinary.logic.visual.transform.template

if {[info object isa class ::XslData]} {
    oo::define ::XslData superclass ::JObject
} else {
oo::class create ::XslData {
    superclass ::JObject
}
}

oo::define ::XslData {
    method initDefaults_XslData {} {
        my variable NAME ROOT_IMPORT_URI
        set NAME {}
        set ROOT_IMPORT_URI {}
    }
    method initFields_XslData {} {
        my jset NAME "XSL_NAME"
        my jset ROOT_IMPORT_URI "ROOT_IMPORT_URI"
        return
    }
    
    
    constructor {} {
        my initDefaults_XslData
        next
        my initFields_XslData
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.XslData} ::XslData

namespace eval ::XslData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::XslData new]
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
        return [::XslData::staticGet_instance]
    }
}


