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
# package org.allbinary.business.installer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InitDb}

#Warning you must have sql root access
if {[info object isa class ::DynamicInitDb]} {
    oo::define ::DynamicInitDb superclass ::InitDb
} else {
oo::class create ::DynamicInitDb {
    superclass ::InitDb
}
}

oo::define ::DynamicInitDb {
    method initDefaults_DynamicInitDb {} {
    }
    method initFields_DynamicInitDb {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs abeClientInformation
                lappend jctorCalls [list jctor_DynamicInitDb_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs abeClientInformation databaseConnectionInfoInterface
                lappend jctorCalls [list jctor_DynamicInitDb_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching DynamicInitDb constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_DynamicInitDb_1 {abeClientInformation} {
        my setHelper [::InitDbHelperFactory::getInstance $abeClientInformation]
    }
    
    method jctor_DynamicInitDb_2 {abeClientInformation databaseConnectionInfoInterface} {
        my setHelper [::InitDbHelperFactory::getInstance $abeClientInformation $databaseConnectionInfoInterface]
    }
}
jregisterclass {org.allbinary.business.installer.DynamicInitDb} ::DynamicInitDb

namespace eval ::DynamicInitDb {
}


