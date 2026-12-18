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
# package org.allbinary.graphics.j2me
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Exception}

if {[info object isa class ::GraphicsException]} {
    oo::define ::GraphicsException superclass ::Exception
} else {
oo::class create ::GraphicsException {
    superclass ::Exception
}
}

oo::define ::GraphicsException {
    method initDefaults_GraphicsException {} {
        my variable logUtil guiLog
        set logUtil {}
        set guiLog {}
    }
    method initFields_GraphicsException {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset guiLog [::GuiLog::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_GraphicsException
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 3 && [joverload $jctorArgs {String Any String}]} {
                lassign $jctorArgs msg obj method
                lappend jctorCalls [list jctor_GraphicsException_1 {*}$jctorArgs]
                next $msg
                my initFields_GraphicsException
                break
            }
            if {[llength $jctorArgs] == 3 && [joverload $jctorArgs {String String String}]} {
                lassign $jctorArgs msg className method
                lappend jctorCalls [list jctor_GraphicsException_2 {*}$jctorArgs]
                next $msg
                my initFields_GraphicsException
                break
            }
            ::error "No matching GraphicsException constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_GraphicsException_1 {msg obj method} {
        
        try {
            [my jget guiLog] showDialog $msg
            [my jget logUtil] put $msg $obj $method [self]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
        }
    }
    
    method jctor_GraphicsException_2 {msg className method} {
        
        try {
            [my jget guiLog] showDialog $msg
            [my jget logUtil] put $msg $className $method [self]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
        }
    }
}
jregisterclass {org.allbinary.graphics.j2me.GraphicsException} ::GraphicsException

namespace eval ::GraphicsException {
}


