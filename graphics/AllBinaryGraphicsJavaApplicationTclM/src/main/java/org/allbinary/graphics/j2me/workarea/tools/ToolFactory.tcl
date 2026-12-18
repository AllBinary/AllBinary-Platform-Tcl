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
# package org.allbinary.graphics.j2me.workarea.tools

if {[info object isa class ::ToolFactory]} {
    oo::define ::ToolFactory superclass ::JObject
} else {
oo::class create ::ToolFactory {
    superclass ::JObject
}
}

oo::define ::ToolFactory {
    method initDefaults_ToolFactory {} {
        my variable logUtil commonStrings selectedTool tool SELECTED_LABEL
        set logUtil {}
        set commonStrings {}
        set selectedTool {}
        set tool {}
        set SELECTED_LABEL {}
    }
    method initFields_ToolFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset selectedTool {}
        my jset tool {}
        my jset SELECTED_LABEL "Selected: "
        return
    }

    constructor {} {
        my initDefaults_ToolFactory
        next
        my initFields_ToolFactory
    }
    
    

    method setSelectedTool {tool} {
        try {
            [::StatusFactory::getInstance] setStatus [string cat [my jget SELECTED_LABEL] $tool]
            my jset tool $tool
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "setSelectionTool" $e
        }
    }
    

    method getSelectedToolFactory {} {
        my variable selectedTool tool
        [::StatusFactory::getInstance] setStatus [string cat "Tool In Use: " $tool]
        if {[expr {$tool ne {}}]} {
            my jset selectedTool [[::GraphicItemFactory::getInstance] getInstance $tool]
            [my jget logUtil] putF [string cat "New Tool: " [jstr $selectedTool]] [self] "getSelectedToolFactory"
            return $selectedTool
        } else {
            return {}
        }
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolFactory} ::ToolFactory

namespace eval ::ToolFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ToolFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::ToolFactory::staticGet_instance]
    }
}


