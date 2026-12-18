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
# package org.allbinary.input.motion.button
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseTouchInput}

if {[info object isa class ::NoButtonsBuilder]} {
    oo::define ::NoButtonsBuilder superclass ::BaseTouchInput
} else {
oo::class create ::NoButtonsBuilder {
    superclass ::BaseTouchInput
}
}

oo::define ::NoButtonsBuilder {
    method initDefaults_NoButtonsBuilder {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_NoButtonsBuilder {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_NoButtonsBuilder
        next
        my initFields_NoButtonsBuilder
    }
    

    method getList {} {
        my variable logUtil
        try {
            $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            set list [[::BasicArrayListUtil::getInstance] getImmutableInstance]
            return $list
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget GET_LIST] $e
            return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        }
    }
}
jregisterclass {org.allbinary.input.motion.button.NoButtonsBuilder} ::NoButtonsBuilder

namespace eval ::NoButtonsBuilder {
}


