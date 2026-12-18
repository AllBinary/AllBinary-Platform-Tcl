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
# package org.allbinary.data.tables

if {[info object isa class ::TableDataFactory]} {
    oo::define ::TableDataFactory superclass ::JObject
} else {
oo::class create ::TableDataFactory {
    superclass ::JObject
}
}

oo::define ::TableDataFactory {
    method initDefaults_TableDataFactory {} {
        my variable INTEGER_MAX_VALUE_STRING ZERO_STRING
        set INTEGER_MAX_VALUE_STRING {}
        set ZERO_STRING {}
    }
    method initFields_TableDataFactory {} {
        my jset INTEGER_MAX_VALUE_STRING [jstr [::Integer::staticGet_MAX_VALUE]]
        my jset ZERO_STRING [[::CommonPhoneStrings::getInstance] jget ZERO]
        return
    }

    constructor {} {
        my initDefaults_TableDataFactory
        next
        my initFields_TableDataFactory
    }
    
}
jregisterclass {org.allbinary.data.tables.TableDataFactory} ::TableDataFactory

namespace eval ::TableDataFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TableDataFactory new]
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
        return [::TableDataFactory::staticGet_instance]
    }
}


