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
# package org.allbinary.input.automation.robot.osgi

if {[info object isa class ::InputAutomationRobotBundleActivator]} {
    oo::define ::InputAutomationRobotBundleActivator superclass ::JObject
} else {
oo::class create ::InputAutomationRobotBundleActivator {
    superclass ::JObject
}
}

oo::define ::InputAutomationRobotBundleActivator {
    method initDefaults_InputAutomationRobotBundleActivator {} {
        my variable logUtil commonStrings inputRobotInterface serviceFactory
        set logUtil {}
        set commonStrings {}
        set inputRobotInterface {}
        set serviceFactory {}
    }
    method initFields_InputAutomationRobotBundleActivator {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_InputAutomationRobotBundleActivator
        next
        my initFields_InputAutomationRobotBundleActivator
        my init
    }
    

    method init {} {
        ::error [jexception RuntimeException {}]
    }
    

    method registerAsService {bundleContext} {
        ::OSGIActivatorUtil::registerAsService $bundleContext [my getServiceFactory] [{::InputAutomationRobotServiceInterface} getName]
    }
    

    method getInputAutomationRobotChangeListener {context} {
        set serviceReference [$context getServiceReference [{::InputAutomationRobotChangeListener} getName]]
        if {[expr {$serviceReference ne {}}]} {
            set inputAutomationRobotChangeListener [$context getService $serviceReference]
            if {[expr {$inputAutomationRobotChangeListener eq {}}]} {
                ::error [jexception Exception "No Service For ServiceReference"]
            }
            return $inputAutomationRobotChangeListener
        } else {
            [my jget logUtil] putF [string cat "No ServiceReference: " [{::InputAutomationRobotChangeListener} getName]] [self] "getInputAutomationRobotChangeListener"
            return {}
        }
    }
    

    method addRobots {context} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "addRobots"
            set inputAutomationRobotChangeListener [my getInputAutomationRobotChangeListener $context]
            if {[expr {$inputAutomationRobotChangeListener ne {}}]} {
                for {set index 0} {[expr {$index < [[my getInputRobotInterface] length]}]} {jpostincr index 1} {
                    set inputAutomationRobotChangeEvent [::InputAutomationRobotUtil::getChangeEvent [[my getInputRobotInterface] get $index]]
                    $inputAutomationRobotChangeListener onAdd $inputAutomationRobotChangeEvent
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil putF [$commonStrings jget EXCEPTION] [self] "addModules"
        }
    }
    

    method removeRobots {context} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "removeRobots"
            set inputAutomationRobotChangeListener [my getInputAutomationRobotChangeListener $context]
            if {[expr {$inputAutomationRobotChangeListener ne {}}]} {
                for {set index 0} {[expr {$index < [[my getInputRobotInterface] length]}]} {jpostincr index 1} {
                    set inputAutomationRobotChangeEvent [::InputAutomationRobotUtil::getChangeEvent [[my getInputRobotInterface] get $index]]
                    $inputAutomationRobotChangeListener onRemove $inputAutomationRobotChangeEvent
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil putF [$commonStrings jget EXCEPTION] [self] "removeRobots"
        }
    }
    

    method start {context} {
        my variable commonStrings
        [my jget logUtil] putF [$commonStrings jget START] [self] [$commonStrings jget START]
        my addRobots $context
        my registerAsService $context
    }
    

    method stop {context} {
        [my jget logUtil] putF "Stop" [self] [[my jget commonStrings] jget START]
        my removeRobots $context
    }
    

    method getServiceFactory {} {
        return [my jget serviceFactory]
    }
    

    method setServiceFactory {serviceObject} {
        my jset serviceFactory $serviceObject
    }
    

    method getInputRobotInterface {} {
        return [my jget inputRobotInterface]
    }
    

    method setInputRobotInterface {inputRobotInterface} {
        my jset inputRobotInterface $inputRobotInterface
    }
}
jregisterclass {org.allbinary.input.automation.robot.osgi.InputAutomationRobotBundleActivator} ::InputAutomationRobotBundleActivator {::BundleActivator}

namespace eval ::InputAutomationRobotBundleActivator {
}


