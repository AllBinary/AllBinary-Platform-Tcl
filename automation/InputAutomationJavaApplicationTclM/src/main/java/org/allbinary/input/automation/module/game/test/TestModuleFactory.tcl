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
# package org.allbinary.input.automation.module.game.test
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbstractInputAutomationFactory}

if {[info object isa class ::TestModuleFactory]} {
    oo::define ::TestModuleFactory superclass ::AbstractInputAutomationFactory
} else {
oo::class create ::TestModuleFactory {
    superclass ::AbstractInputAutomationFactory
}
}

oo::define ::TestModuleFactory {
    method initDefaults_TestModuleFactory {} {
        my variable blankModuleConfigurationJPanel
        set blankModuleConfigurationJPanel {}
    }
    method initFields_TestModuleFactory {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_TestModuleFactory
        next [::TestModuleFactory::staticGet_NAME] [::BlankModuleConfigurationJPanel new]
    }
    

    method getName {} {
        return [::TestModuleFactory::staticGet_NAME]
    }
    

    method getConfigurationJPanel {} {
        return [my jget blankModuleConfigurationJPanel]
    }
    

    method getInstance {} {
        return {}
    }
}
jregisterclass {org.allbinary.input.automation.module.game.test.TestModuleFactory} ::TestModuleFactory

namespace eval ::TestModuleFactory {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue [string cat "Test New Game" [::InputAutomationModuleData::staticGet_MODULE_NAME_END]]
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
}


