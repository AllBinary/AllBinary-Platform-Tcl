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

if {[info object isa class ::DefaultListModelHelper]} {
    oo::define ::DefaultListModelHelper superclass ::JObject
} else {
oo::class create ::DefaultListModelHelper {
    superclass ::JObject
}
}

oo::define ::DefaultListModelHelper {
    method initDefaults_DefaultListModelHelper {} {
        my variable defaultListModel vector
        set defaultListModel {}
        set vector {}
    }
    method initFields_DefaultListModelHelper {} {
        
        
        return
    }
    
    constructor {} {
        my initDefaults_DefaultListModelHelper
        next
        my jset vector [::BasicArrayListD new]
        my jset defaultListModel [::DefaultListModel new]
    }
    

    method initDefaultModelList {} {
        my variable defaultListModel vector
        my jset defaultListModel [::DefaultListModel new]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set moduleName [$vector get $index]
            $defaultListModel addElement $moduleName
        }
    }
    

    method getListModel {} {
        return [my jget defaultListModel]
    }
    

    method add {string} {
        [my jget vector] add $string
    }
    

    method remove {string} {
        [my jget vector] remove $string
    }
}
jregisterclass {org.allbinary.input.automation.module.DefaultListModelHelper} ::DefaultListModelHelper

namespace eval ::DefaultListModelHelper {
}


