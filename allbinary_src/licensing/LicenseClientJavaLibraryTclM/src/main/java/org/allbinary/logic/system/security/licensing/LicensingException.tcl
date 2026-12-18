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
# package org.allbinary.logic.system.security.licensing
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Exception}

if {[info object isa class ::LicensingException]} {
    oo::define ::LicensingException superclass ::Exception
} else {
oo::class create ::LicensingException {
    superclass ::Exception
}
}

oo::define ::LicensingException {
    method initDefaults_LicensingException {} {
    }
    method initFields_LicensingException {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_LicensingException_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs msg
                lappend jctorCalls [list jctor_LicensingException_2 {*}$jctorArgs]
                next $msg
                break
            }
            ::error "No matching LicensingException constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_LicensingException_1 {} {
    }
    
    method jctor_LicensingException_2 {msg} {
        
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.LicensingException} ::LicensingException

namespace eval ::LicensingException {
    variable serialVersionUIDValue {}
    variable serialVersionUIDSet 0
    proc staticGet_serialVersionUID {} {
        variable serialVersionUIDValue
        variable serialVersionUIDSet
        if {!$serialVersionUIDSet} {
            set serialVersionUIDSet 1
            set serialVersionUIDValue 1
        }
        return $serialVersionUIDValue
    }
    proc staticSet_serialVersionUID {value} {
        variable serialVersionUIDValue
        variable serialVersionUIDSet
        set serialVersionUIDSet 1
        set serialVersionUIDValue $value
    }
}


