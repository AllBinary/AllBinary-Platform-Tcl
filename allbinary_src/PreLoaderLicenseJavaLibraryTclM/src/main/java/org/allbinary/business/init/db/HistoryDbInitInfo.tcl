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
# package org.allbinary.business.init.db
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DbInitInfo}

if {[info object isa class ::HistoryDbInitInfo]} {
    oo::define ::HistoryDbInitInfo superclass ::DbInitInfo
} else {
oo::class create ::HistoryDbInitInfo {
    superclass ::DbInitInfo
}
}

oo::define ::HistoryDbInitInfo {
    method initDefaults_HistoryDbInitInfo {} {
    }
    method initFields_HistoryDbInitInfo {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_HistoryDbInitInfo_1 {*}$jctorArgs]
                next [::HistoryDbInitInfo::staticGet_INITFILE] true
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs read
                lappend jctorCalls [list jctor_HistoryDbInitInfo_2 {*}$jctorArgs]
                next [::HistoryDbInitInfo::staticGet_INITFILE] $read
                break
            }
            ::error "No matching HistoryDbInitInfo constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_HistoryDbInitInfo_1 {} {
        
    }
    
    method jctor_HistoryDbInitInfo_2 {read} {
        
    }
}
jregisterclass {org.allbinary.business.init.db.HistoryDbInitInfo} ::HistoryDbInitInfo

namespace eval ::HistoryDbInitInfo {
    variable INITFILEValue {}
    variable INITFILESet 0
    proc staticGet_INITFILE {} {
        variable INITFILEValue
        variable INITFILESet
        if {!$INITFILESet} {
            set INITFILESet 1
            set INITFILEValue "historydbinitdata.dat"
        }
        return $INITFILEValue
    }
    proc staticSet_INITFILE {value} {
        variable INITFILEValue
        variable INITFILESet
        set INITFILESet 1
        set INITFILEValue $value
    }
}


