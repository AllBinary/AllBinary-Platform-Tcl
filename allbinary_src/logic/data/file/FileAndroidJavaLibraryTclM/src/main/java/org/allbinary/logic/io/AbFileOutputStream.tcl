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
# package org.allbinary.logic.io
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::OutputStream}

if {[info object isa class ::AbFileOutputStream]} {
    oo::define ::AbFileOutputStream superclass ::OutputStream
} else {
oo::class create ::AbFileOutputStream {
    superclass ::OutputStream
}
}

oo::define ::AbFileOutputStream {
    method initDefaults_AbFileOutputStream {} {
        my variable fileOutputStream
        set fileOutputStream {}
    }
    method initFields_AbFileOutputStream {} {
        
        return
    }
    
    
    
    
    
    constructor {fileOutputStream} {
        my initDefaults_AbFileOutputStream
        next
        my jset fileOutputStream $fileOutputStream
    }
    
    method close {args} {
        if {[llength $args] == 0} {
        [my jget fileOutputStream] close
            return
        }
        return [next {*}$args]
    }
    

    method getChannel {} {
        return [[my jget fileOutputStream] getChannel]
    }
    
    method write {args} {
        if {[llength $args] == 1 && [joverload $args {array_BYTE}]} {
            lassign $args buffer
        [my jget fileOutputStream] write $buffer
            return
        }
        if {[llength $args] == 3} {
            lassign $args buffer offset count
        [my jget fileOutputStream] write $buffer $offset $count
            return
        }
        if {[llength $args] == 1 && [joverload $args {INT}]} {
            lassign $args b
        [my jget fileOutputStream] write $b
            return
        }
        return [next {*}$args]
    }
    
    
}
jregisterclass {org.allbinary.logic.io.AbFileOutputStream} ::AbFileOutputStream

namespace eval ::AbFileOutputStream {
    proc createFromAbFile {file} {
        return [::AbFileOutputStream new [::FileOutputStream new [::AbFileNativeUtil::get $file]]]
    }
    proc createFromAbFileAppend {file append} {
        return [::AbFileOutputStream new [::FileOutputStream new [$file getPath]]]
    }
    proc createFromFilePath {name} {
        return [::AbFileOutputStream new [::FileOutputStream new $name]]
    }
    proc createFromFilePathAppend {name append} {
        return [::AbFileOutputStream new [::FileOutputStream new $name]]
    }
}


