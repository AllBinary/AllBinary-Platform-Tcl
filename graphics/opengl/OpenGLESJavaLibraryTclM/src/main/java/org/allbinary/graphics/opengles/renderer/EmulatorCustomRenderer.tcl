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
# package org.allbinary.graphics.opengles.renderer

if {[info object isa class ::EmulatorCustomRenderer]} {
    oo::define ::EmulatorCustomRenderer superclass ::JObject
} else {
oo::class create ::EmulatorCustomRenderer {
    superclass ::JObject
}
}

oo::define ::EmulatorCustomRenderer {
    method initDefaults_EmulatorCustomRenderer {} {
        my jset logUtil {}
        my jset commonStrings {}
        my jset renderStrings {}
    }
    method initFields_EmulatorCustomRenderer {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset renderStrings [::RendererStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_EmulatorCustomRenderer
        next
        my initFields_EmulatorCustomRenderer
    }
    

    method onSurfaceCreated {gl eglConfig} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget renderStrings] jget ON_SURFACE_CREATED]
        set initEmulatorFactory [::InitEmulatorFactory::getInstance]
        if {[expr {![$initEmulatorFactory isInitEmulator]}]} {
            try {
                set WAIT_FOR_EMULATOR "Waiting on Emulator Initialization"
                while {[expr {![$initEmulatorFactory isInitEmulator]}]} {
                    ::PreLogUtil::put $WAIT_FOR_EMULATOR [self] [[my jget renderStrings] jget ON_SURFACE_CREATED]
                    ::Thread::sleep 180
                }
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget renderStrings] jget ON_SURFACE_CREATED] $e
            }
        }
    }
}
jregisterclass {org.allbinary.graphics.opengles.renderer.EmulatorCustomRenderer} ::EmulatorCustomRenderer

namespace eval ::EmulatorCustomRenderer {
}


