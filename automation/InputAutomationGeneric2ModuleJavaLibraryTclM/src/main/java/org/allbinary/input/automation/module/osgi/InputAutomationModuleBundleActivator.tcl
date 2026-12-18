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
# package org.allbinary.input.automation.module.osgi

if {[info object isa class ::InputAutomationModuleBundleActivator]} {
    oo::define ::InputAutomationModuleBundleActivator superclass ::JObject
} else {
oo::class create ::InputAutomationModuleBundleActivator {
    superclass ::JObject
}
}

oo::define ::InputAutomationModuleBundleActivator {
    method initDefaults_InputAutomationModuleBundleActivator {} {
        my variable logUtil commonStrings inputAutomationModuleInterface serviceFactory
        set logUtil {}
        set commonStrings {}
        set inputAutomationModuleInterface {}
        set serviceFactory {}
    }
    method initFields_InputAutomationModuleBundleActivator {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_InputAutomationModuleBundleActivator
        next
        my initFields_InputAutomationModuleBundleActivator
        my init
    }
    

    method init {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getInputAutomationConfigurationModuleChangeListener {context} {
        set serviceReference [$context getServiceReference [{::InputAutomationConfigurationModuleChangeListener} getName]]
        if {[expr {$serviceReference ne {}}]} {
            set inputAutomationConfigurationModuleChangeListener [$context getService $serviceReference]
            if {[expr {$inputAutomationConfigurationModuleChangeListener eq {}}]} {
                ::error [jexception Exception "No Service For ServiceReference"]
            }
            return $inputAutomationConfigurationModuleChangeListener
        } else {
            [my jget logUtil] putF [string cat "No ServiceReference: " [{::InputAutomationConfigurationModuleChangeListener} getName]] [self] "addModules"
            return {}
        }
    }
    

    method addModules {context} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "addModules"
            set inputAutomationConfigurationModuleChangeListener [my getInputAutomationConfigurationModuleChangeListener $context]
            if {[expr {$inputAutomationConfigurationModuleChangeListener ne {}}]} {
                for {set index 0} {[expr {$index < [[my getInputAutomationModuleInterface] length]}]} {jpostincr index 1} {
                    set inputAutomationConfigurationModuleChangeEvent [::InputAutomationConfigurationUtil::getChangeEvent [[my getInputAutomationModuleInterface] get $index]]
                    $inputAutomationConfigurationModuleChangeListener onAdd $inputAutomationConfigurationModuleChangeEvent
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil putF [$commonStrings jget EXCEPTION] [self] "addModules"
        }
    }
    

    method registerAsService {bundleContext} {
        ::OSGIActivatorUtil::registerAsService $bundleContext [my getServiceFactory] [{::InputAutomationModuleServiceInterface} getName]
    }
    

    method removeModules {context} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "removeModules"
            set inputAutomationConfigurationModuleChangeListener [my getInputAutomationConfigurationModuleChangeListener $context]
            if {[expr {$inputAutomationConfigurationModuleChangeListener ne {}}]} {
                for {set index 0} {[expr {$index < [[my getInputAutomationModuleInterface] length]}]} {jpostincr index 1} {
                    set inputAutomationConfigurationModuleChangeEvent [::InputAutomationConfigurationUtil::getChangeEvent [[my getInputAutomationModuleInterface] get $index]]
                    $inputAutomationConfigurationModuleChangeListener onRemove $inputAutomationConfigurationModuleChangeEvent
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil putF [$commonStrings jget EXCEPTION] [self] "removeModules"
        }
    }
    

    method start {context} {
        my variable commonStrings
        [my jget logUtil] putF [$commonStrings jget START] [self] [$commonStrings jget START]
        my addModules $context
        my registerAsService $context
    }
    

    method stop {context} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "stop"
        my removeModules $context
    }
    

    method getInputAutomationModuleInterface {} {
        return [my jget inputAutomationModuleInterface]
    }
    

    method setInputAutomationModuleInterface {inputAutomationModuleInterface} {
        my jset inputAutomationModuleInterface $inputAutomationModuleInterface
    }
    

    method getServiceFactory {} {
        return [my jget serviceFactory]
    }
    

    method setServiceFactory {serviceObject} {
        my jset serviceFactory $serviceObject
    }
}
jregisterclass {org.allbinary.input.automation.module.osgi.InputAutomationModuleBundleActivator} ::InputAutomationModuleBundleActivator {::BundleActivator}

namespace eval ::InputAutomationModuleBundleActivator {
}


