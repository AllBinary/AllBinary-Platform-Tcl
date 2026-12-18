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
# package org.allbinary.input.automation.module
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InputAutomationModuleFactoryInterface}

if {[info object isa class ::AbstractInputAutomationFactory]} {
    oo::define ::AbstractInputAutomationFactory superclass ::InputAutomationModuleFactoryInterface
} else {
oo::class create ::AbstractInputAutomationFactory {
    superclass ::InputAutomationModuleFactoryInterface
}
}

oo::define ::AbstractInputAutomationFactory {
    method initDefaults_AbstractInputAutomationFactory {} {
        my variable name jPanel helpSet
        set name {}
        set jPanel {}
        set helpSet {}
    }
    method initFields_AbstractInputAutomationFactory {} {
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_AbstractInputAutomationFactory
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs name jPanel helpSet
                lappend jctorCalls [list jctor_AbstractInputAutomationFactory_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs name jPanel
                lappend jctorCalls [list jctor_AbstractInputAutomationFactory_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching AbstractInputAutomationFactory constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_AbstractInputAutomationFactory_1 {name jPanel helpSet} {
        my jset name $name
        my jset jPanel $jPanel
        my jset helpSet $helpSet
    }
    
    method jctor_AbstractInputAutomationFactory_2 {name jPanel} {
        my jset name $name
        my jset jPanel $jPanel
        set url [[jclassname [self]] getResource "/help/Help.hs"]
        my jset helpSet [[::JavaHelpUtil::getInstance] getHelpSet $url]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getConfigurationJPanel {} {
        return [my jget jPanel]
    }
    
    method getHelpSet {args} {
        if {[llength $args] == 0} {
        return [my jget helpSet]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.input.automation.module.AbstractInputAutomationFactory} ::AbstractInputAutomationFactory

namespace eval ::AbstractInputAutomationFactory {
}


