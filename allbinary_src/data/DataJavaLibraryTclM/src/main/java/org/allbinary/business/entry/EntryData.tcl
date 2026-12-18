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
# package org.allbinary.business.entry

if {[info object isa class ::EntryData]} {
    oo::define ::EntryData superclass ::JObject
} else {
oo::class create ::EntryData {
    superclass ::JObject
}
}

oo::define ::EntryData {
    method initDefaults_EntryData {} {
        my variable ID ENCRYPTION TIMECREATED LASTMODIFIED DEFAULT SPECIAL ENABLE YES NO
        set ID {}
        set ENCRYPTION {}
        set TIMECREATED {}
        set LASTMODIFIED {}
        set DEFAULT {}
        set SPECIAL {}
        set ENABLE {}
        set YES {}
        set NO {}
    }
    method initFields_EntryData {} {
        my jset ID "ENTRY_ID"
        my jset ENCRYPTION "ENTRY_ENCRYPTION"
        my jset TIMECREATED "ENTRY_TIMECREATED"
        my jset LASTMODIFIED "ENTRY_LASTMODIFIED"
        my jset DEFAULT "ENTRY_DEFAULT"
        my jset SPECIAL "ENTRY_SPECIAL"
        my jset ENABLE "ENTRY_ENABLE"
        my jset YES "Yes"
        my jset NO "No"
        return
    }
    
    
    constructor {} {
        my initDefaults_EntryData
        next
        my initFields_EntryData
    }
}
jregisterclass {org.allbinary.business.entry.EntryData} ::EntryData

namespace eval ::EntryData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::EntryData new]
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
        return [::EntryData::staticGet_instance]
    }
}


