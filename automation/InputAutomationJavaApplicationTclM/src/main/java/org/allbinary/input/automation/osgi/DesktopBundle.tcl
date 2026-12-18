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
# package org.allbinary.input.automation.osgi

if {[info object isa class ::DesktopBundle]} {
    oo::define ::DesktopBundle superclass ::JObject
} else {
oo::class create ::DesktopBundle {
    superclass ::JObject
}
}

oo::define ::DesktopBundle {
    method initDefaults_DesktopBundle {} {
        my variable bundle
        set bundle {}
    }
    method initFields_DesktopBundle {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_DesktopBundle
        next
        set bundleContext [::InputAutomationBundleActivator::getBundleContext]
        if {[expr {$bundleContext ne {}}]} {
            set bundleArray [$bundleContext getBundles]
            for {set index 0} {[expr {$index < [$bundleArray length]}]} {jpostincr index 1} {
                set bundle [$bundleArray get $index]
                set symbolicName [$bundle getSymbolicName]
                if {[expr {[jcompareto $symbolicName [::DesktopBundle::staticGet_DESKTOP_SYMBOLIC_NAME]] == 0}]} {
                    my jset bundle $bundle
                }
            }
        } else {
            set textJDialog [::BasicTextJDialog new "BundlContext is Null"]
            $textJDialog setVisible true
        }
    }
    

    method start {} {
        [my jget bundle] start
    }
}
jregisterclass {org.allbinary.input.automation.osgi.DesktopBundle} ::DesktopBundle

namespace eval ::DesktopBundle {
    variable DESKTOP_SYMBOLIC_NAMEValue {}
    variable DESKTOP_SYMBOLIC_NAMESet 0
    proc staticGet_DESKTOP_SYMBOLIC_NAME {} {
        variable DESKTOP_SYMBOLIC_NAMEValue
        variable DESKTOP_SYMBOLIC_NAMESet
        if {!$DESKTOP_SYMBOLIC_NAMESet} {
            set DESKTOP_SYMBOLIC_NAMESet 1
            set DESKTOP_SYMBOLIC_NAMEValue "org.knopflerfish.bundle.desktop"
        }
        return $DESKTOP_SYMBOLIC_NAMEValue
    }
    proc staticSet_DESKTOP_SYMBOLIC_NAME {value} {
        variable DESKTOP_SYMBOLIC_NAMEValue
        variable DESKTOP_SYMBOLIC_NAMESet
        set DESKTOP_SYMBOLIC_NAMESet 1
        set DESKTOP_SYMBOLIC_NAMEValue $value
    }
}


