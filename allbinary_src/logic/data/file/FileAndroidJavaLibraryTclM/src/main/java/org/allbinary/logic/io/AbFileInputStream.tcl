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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InputStream}

if {[info object isa class ::AbFileInputStream]} {
    oo::define ::AbFileInputStream superclass ::InputStream
} else {
oo::class create ::AbFileInputStream {
    superclass ::InputStream
}
}

oo::define ::AbFileInputStream {
    method initDefaults_AbFileInputStream {} {
        my variable fileInputStream
        set fileInputStream {}
    }
    method initFields_AbFileInputStream {} {
        
        return
    }
    
    constructor {fileInputStream} {
        my initDefaults_AbFileInputStream
        next
        my jset fileInputStream $fileInputStream
    }
    

    method mark {readlimit} {
        [my jget fileInputStream] mark $readlimit
    }
    

    method markSupported {} {
        return [[my jget fileInputStream] markSupported]
    }
    

    method reset {} {
        [my jget fileInputStream] reset
    }
    

    method available {} {
        return [[my jget fileInputStream] available]
    }
    

    method close {} {
        [my jget fileInputStream] close
    }
    

    method getChannel {} {
        return [[my jget fileInputStream] getChannel]
    }
    
    method read {args} {
        if {[llength $args] == 0} {
        return [[my jget fileInputStream] read]
            return
        }
        if {[llength $args] == 1} {
            lassign $args b
        return [[my jget fileInputStream] read $b]
            return
        }
        if {[llength $args] == 3} {
            lassign $args buffer offset count
        return [[my jget fileInputStream] read $buffer $offset $count]
            return
        }
        return [next {*}$args]
    }
    
    
    

    method skip {n} {
        return [[my jget fileInputStream] skip $n]
    }
}
jregisterclass {org.allbinary.logic.io.AbFileInputStream} ::AbFileInputStream

namespace eval ::AbFileInputStream {
}


