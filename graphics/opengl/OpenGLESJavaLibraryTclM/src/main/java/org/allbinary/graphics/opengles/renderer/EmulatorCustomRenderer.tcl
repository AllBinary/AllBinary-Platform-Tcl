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
        my variable logUtil commonStrings renderStrings
        set logUtil {}
        set commonStrings {}
        set renderStrings {}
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
        my variable logUtil commonStrings renderStrings
        $logUtil putF [$commonStrings jget START] [self] [$renderStrings jget ON_SURFACE_CREATED]
        set initEmulatorFactory [::InitEmulatorFactory::getInstance]
        if {[expr {![$initEmulatorFactory isInitEmulator]}]} {
            try {
                set WAIT_FOR_EMULATOR "Waiting on Emulator Initialization"
                while {[expr {![$initEmulatorFactory isInitEmulator]}]} {
                    ::PreLogUtil::put $WAIT_FOR_EMULATOR [self] [$renderStrings jget ON_SURFACE_CREATED]
                    ::Thread::sleep 180
                }
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$renderStrings jget ON_SURFACE_CREATED] $e
            }
        }
    }
}
jregisterclass {org.allbinary.graphics.opengles.renderer.EmulatorCustomRenderer} ::EmulatorCustomRenderer

namespace eval ::EmulatorCustomRenderer {
}


