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

if {[info object isa class ::InputAutomationModuleOSGIServiceVisitor]} {
    oo::define ::InputAutomationModuleOSGIServiceVisitor superclass ::JObject
} else {
oo::class create ::InputAutomationModuleOSGIServiceVisitor {
    superclass ::JObject
}
}

oo::define ::InputAutomationModuleOSGIServiceVisitor {
    method initDefaults_InputAutomationModuleOSGIServiceVisitor {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_InputAutomationModuleOSGIServiceVisitor {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_InputAutomationModuleOSGIServiceVisitor
        next
        my initFields_InputAutomationModuleOSGIServiceVisitor
    }
    
    method visit {args} {
        if {[llength $args] == 1 && [joverload $args {Any}]} {
            lassign $args anyType
        return [my visit $anyType]
            return
        }
        if {[llength $args] == 1 && [joverload $args {OSGIServiceInterface}]} {
            lassign $args osgiServiceInterface
        try {
            set inputAutomationModuleService $osgiServiceInterface
            set inputAutomationModuleInterfaceArray [$inputAutomationModuleService getInputAutomationModuleInterfaceArray]
            for {set index 0} {[expr {$index < [$inputAutomationModuleInterfaceArray length]}]} {jpostincr index 1} {
                [::InputAutomationJFrame::getInstance] onAdd [::InputAutomationConfigurationUtil::getChangeEvent [$inputAutomationModuleInterfaceArray get $index]]
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "visit" $e
            return false
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.input.automation.module.osgi.InputAutomationModuleOSGIServiceVisitor} ::InputAutomationModuleOSGIServiceVisitor {::OSGIServiceVisitorInterface}

namespace eval ::InputAutomationModuleOSGIServiceVisitor {
}


