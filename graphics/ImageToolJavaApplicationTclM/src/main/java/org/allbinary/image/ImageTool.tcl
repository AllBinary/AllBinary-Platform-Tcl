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
# package org.allbinary.image
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ARunnable}

if {[info object isa class ::ImageTool]} {
    oo::define ::ImageTool superclass ::JObject
} else {
oo::class create ::ImageTool {
    superclass ::JObject
}
}

oo::define ::ImageTool {
    method initDefaults_ImageTool {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_ImageTool {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_ImageTool
        next
        my initFields_ImageTool
    }
    
}
jregisterclass {org.allbinary.image.ImageTool} ::ImageTool

namespace eval ::ImageTool {
    proc main {args} {
        ::EventQueue::invokeLater [::ImageTool_ImageTool_Anon_main_1 new]
    }
}

if {[info object isa class ::ImageTool_ImageTool_Anon_main_1]} {
    oo::define ::ImageTool_ImageTool_Anon_main_1 superclass ::ARunnable
} else {
oo::class create ::ImageTool_ImageTool_Anon_main_1 {
    superclass ::ARunnable
}
}

oo::define ::ImageTool_ImageTool_Anon_main_1 {
    method initDefaults_ImageTool_ImageTool_Anon_main_1 {} {
    }
    method initFields_ImageTool_ImageTool_Anon_main_1 {} {
        return
    }
        
    constructor {} {
            next
        }
        

        method run {} {
            set logUtil [::LogUtil::getInstance]
            set commonStrings [::CommonStrings::getInstance]
            try {
                $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget RUN]
                [::ImageToolJFrame new] setVisible true
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.image.ImageTool_ImageTool_Anon_main_1} ::ImageTool_ImageTool_Anon_main_1

namespace eval ::ImageTool_ImageTool_Anon_main_1 {
}


