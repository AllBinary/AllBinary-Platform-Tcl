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
# package org.allbinary.midlet
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryMidlet}

#SWTForJ2ME
if {[info object isa class ::ProgressMidlet]} {
    oo::define ::ProgressMidlet superclass ::AllBinaryMidlet
} else {
oo::class create ::ProgressMidlet {
    superclass ::AllBinaryMidlet
}
}

oo::define ::ProgressMidlet {
    method initDefaults_ProgressMidlet {} {
        my variable logUtil abeClientInformation
        set logUtil {}
        set abeClientInformation {}
    }
    method initFields_ProgressMidlet {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {clientInformationFactory} {
        my initDefaults_ProgressMidlet
        next
        my initFields_ProgressMidlet
        my preInit
        my jset abeClientInformation [$clientInformationFactory getInstance]
    }
    

    method preInit {} {
    }
    

    method exitProgress {isProgress} {
        my variable logUtil
        set processor [[::MidletExitProcessorFactory::getInstance] getExitInstance [self]]
        try {
            set primaryThreadPool [::PrimaryThreadPool::getInstance]
            set runnable [::ExitRunnable new [self] $processor $isProgress]
            $primaryThreadPool runTask $runnable
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "exit" $e
            try {
                $processor process
            } on error {e2 jcatchOptions} {
            set e2 [jcaughtThrowable $e2 $jcatchOptions]
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "exit" $e
            }
        }
    }
}
jregisterclass {org.allbinary.midlet.ProgressMidlet} ::ProgressMidlet

namespace eval ::ProgressMidlet {
}


