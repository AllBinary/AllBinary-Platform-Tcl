# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.logic.io
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Reader}

if {[info object isa class ::NullReader]} {
    oo::define ::NullReader superclass ::Reader
} else {
oo::class create ::NullReader {
    superclass ::Reader
}
}

oo::define ::NullReader {
    method initDefaults_NullReader {} {
    }
    method initFields_NullReader {} {
        return
    }

    constructor {} {
        my initDefaults_NullReader
        next
        my initFields_NullReader
    }
    
    method read {args} {
        if {[llength $args] == 0} {
        return [expr {-1}]
            return
        }
        if {[llength $args] == 3} {
            lassign $args cbuf off len
        return [expr {-1}]
            return
        }
        return [next {*}$args]
    }
    
    

    method ready {} {
        return false
    }
    

    method skip {n} {
        return 0
    }
    

    method close {} {
    }
}
jregisterclass {org.allbinary.logic.io.NullReader} ::NullReader

namespace eval ::NullReader {
    variable NULL_READERValue {}
    variable NULL_READERSet 0
    proc staticGet_NULL_READER {} {
        variable NULL_READERValue
        variable NULL_READERSet
        if {!$NULL_READERSet} {
            set NULL_READERSet 1
            set NULL_READERValue [::NullReader new]
        }
        return $NULL_READERValue
    }
    proc staticSet_NULL_READER {value} {
        variable NULL_READERValue
        variable NULL_READERSet
        set NULL_READERSet 1
        set NULL_READERValue $value
    }
}


