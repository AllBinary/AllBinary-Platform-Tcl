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
# package bundle.input.automation

if {[info object isa class ::InputAutomationBundleActivator]} {
    oo::define ::InputAutomationBundleActivator superclass ::JObject
} else {
oo::class create ::InputAutomationBundleActivator {
    superclass ::JObject
}
}

oo::define ::InputAutomationBundleActivator {
    method initDefaults_InputAutomationBundleActivator {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_InputAutomationBundleActivator {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_InputAutomationBundleActivator
        next
        my initFields_InputAutomationBundleActivator
    }
    
    

    method start {bundleContext} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget START]
            my jset bundleContext $bundleContext
            ::InputAutomationBundleActivator::staticSet_moduleManagementThread [::Thread new [::InputAutomationNewBundleRunnable new [self]]]
            [::InputAutomationBundleActivator::staticGet_moduleManagementThread] start
            ::InputAutomationJFrame::create [self]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget START] $e
            ::error $e
        }
    }
    

    method registerAsService {} {
        ::OSGIActivatorUtil::registerAsService [my getBundleContext] [::InputAutomationServiceFactory::getInstance] [{::InputAutomationConfigurationModuleChangeListener} getName]
        ::OSGIActivatorUtil::registerAsService [my getBundleContext] [::InputAutomationServiceFactory::getInstance] [{::InputAutomationRobotChangeListener} getName]
    }
    

    method useServices {} {
        [::InputAutomationRobotServiceConsumer new [my getBundleContext]] process
        [::InputAutomationModuleServiceConsumer new [my getBundleContext]] process
    }
    

    method stop {context} {
        my variable logUtil
        $logUtil putF [[my jget commonStrings] jget START] [self] "stop"
        if {[expr {[::InputAutomationJFrame::getInstance] ne {}}]} {
            ::InputAutomationJFrame::destroy
        } else {
            $logUtil putF "Nothing to stop" [self] "stop"
        }
    }
}
jregisterclass {bundle.input.automation.InputAutomationBundleActivator} ::InputAutomationBundleActivator {::BundleActivator ::InputAutomationBundleActivatorListenerInterface}

namespace eval ::InputAutomationBundleActivator {
    variable moduleManagementThreadValue {}
    variable moduleManagementThreadSet 0
    proc staticGet_moduleManagementThread {} {
        variable moduleManagementThreadValue
        variable moduleManagementThreadSet
        if {!$moduleManagementThreadSet} {
            set moduleManagementThreadSet 1
            set moduleManagementThreadValue {}
        }
        return $moduleManagementThreadValue
    }
    proc staticSet_moduleManagementThread {value} {
        variable moduleManagementThreadValue
        variable moduleManagementThreadSet
        set moduleManagementThreadSet 1
        set moduleManagementThreadValue $value
    }
    variable bundleContextValue {}
    variable bundleContextSet 0
    proc staticGet_bundleContext {} {
        variable bundleContextValue
        variable bundleContextSet
        if {!$bundleContextSet} {
            set bundleContextSet 1
            set bundleContextValue {}
        }
        return $bundleContextValue
    }
    proc staticSet_bundleContext {value} {
        variable bundleContextValue
        variable bundleContextSet
        set bundleContextSet 1
        set bundleContextValue $value
    }
    proc getBundleContext {} {
        return [::InputAutomationBundleActivator::staticGet_bundleContext]
    }
}


