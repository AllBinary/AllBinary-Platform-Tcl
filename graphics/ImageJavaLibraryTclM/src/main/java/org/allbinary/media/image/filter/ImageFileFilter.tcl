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
# package org.allbinary.media.image.filter
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::FileFilter}

#TWB - replace with file visitor version
if {[info object isa class ::ImageFileFilter]} {
    oo::define ::ImageFileFilter superclass ::FileFilter
} else {
oo::class create ::ImageFileFilter {
    superclass ::FileFilter
}
}

oo::define ::ImageFileFilter {
    method initDefaults_ImageFileFilter {} {
    }
    method initFields_ImageFileFilter {} {
        return
    }

    constructor {} {
        next
    }
    

    method accept {f} {
        if {[$f isDirectory]} {
            return true
        }
        set s [$f getName]
        set i [jstringfind $s [jchar [scan "." %c]] last]
        if {[expr {[expr {$i > 0}] && [expr {$i < [jint [expr {[string length $s] - 1}]]}]}]} {
            set ext [string tolower [jsubstring $s [jint [expr {$i + 1}]]]]
            if {[expr {[jequals $ext "jpg"] || [jequals $ext "jpeg"]}]} {
                return true
            }
        }
        return false
    }
    

    method getDescription {} {
        return "Accepts .jpg and .jpeg files"
    }
}
jregisterclass {org.allbinary.media.image.filter.ImageFileFilter} ::ImageFileFilter

namespace eval ::ImageFileFilter {
}


