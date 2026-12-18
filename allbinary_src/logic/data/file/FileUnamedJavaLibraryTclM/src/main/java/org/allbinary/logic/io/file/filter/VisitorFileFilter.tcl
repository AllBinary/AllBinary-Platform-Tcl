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
# package org.allbinary.logic.io.file.filter

if {[info object isa class ::VisitorFileFilter]} {
    oo::define ::VisitorFileFilter superclass ::JObject
} else {
oo::class create ::VisitorFileFilter {
    superclass ::JObject
}
}

oo::define ::VisitorFileFilter {
    method initDefaults_VisitorFileFilter {} {
        my variable booleanVisitorInterface
        set booleanVisitorInterface {}
    }
    method initFields_VisitorFileFilter {} {
        
        return
    }
    
    constructor {booleanVisitorInterface} {
        my initDefaults_VisitorFileFilter
        next
        my jset booleanVisitorInterface $booleanVisitorInterface
    }
    
    method accept {args} {
        if {[llength $args] == 1 && [joverload $args {File}]} {
            lassign $args file
        set abFile [::FileWrapperUtil::wrapFile $file]
        set isFileAcceptable [junbox [[my jget booleanVisitorInterface] visit $abFile] booleanValue]
        return [expr {$isFileAcceptable || [$file isDirectory]}]
            return
        }
        if {[llength $args] == 1 && [joverload $args {AbFile}]} {
            lassign $args file
        set isFileAcceptable [junbox [[my jget booleanVisitorInterface] visit $file] booleanValue]
        return [expr {$isFileAcceptable || [$file isDirectory]}]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.logic.io.file.filter.VisitorFileFilter} ::VisitorFileFilter {::FileFilter}

namespace eval ::VisitorFileFilter {
}


