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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Writer}

if {[info object isa class ::NullWriter]} {
    oo::define ::NullWriter superclass ::Writer
} else {
oo::class create ::NullWriter {
    superclass ::Writer
}
}

oo::define ::NullWriter {
    method initDefaults_NullWriter {} {
    }
    method initFields_NullWriter {} {
        return
    }

    constructor {} {
        my initDefaults_NullWriter
        next
        my initFields_NullWriter
    }
    
    method write {args} {
        if {[llength $args] == 1 && [joverload $args {INT}]} {
            lassign $args c
            return
        }
        if {[llength $args] == 3 && [joverload $args {array_CHAR INT INT}]} {
            lassign $args cbuf off len
            return
        }
        if {[llength $args] == 1 && [joverload $args {String}]} {
            lassign $args str
            return
        }
        if {[llength $args] == 3 && [joverload $args {String INT INT}]} {
            lassign $args str off len
            return
        }
        return [next {*}$args]
    }
    
    
    
    

    method flush {} {
    }
    

    method close {} {
    }
}
jregisterclass {org.allbinary.logic.io.NullWriter} ::NullWriter

namespace eval ::NullWriter {
    variable NULL_WRITERValue {}
    variable NULL_WRITERSet 0
    proc staticGet_NULL_WRITER {} {
        variable NULL_WRITERValue
        variable NULL_WRITERSet
        if {!$NULL_WRITERSet} {
            set NULL_WRITERSet 1
            set NULL_WRITERValue [::NullWriter new]
        }
        return $NULL_WRITERValue
    }
    proc staticSet_NULL_WRITER {value} {
        variable NULL_WRITERValue
        variable NULL_WRITERSet
        set NULL_WRITERSet 1
        set NULL_WRITERValue $value
    }
}


