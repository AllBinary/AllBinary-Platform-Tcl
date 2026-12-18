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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel}

if {[info object isa class ::ActionScriptItemJPanel]} {
    oo::define ::ActionScriptItemJPanel superclass ::JPanel
} else {
oo::class create ::ActionScriptItemJPanel {
    superclass ::JPanel
}
}

oo::define ::ActionScriptItemJPanel {
    method initDefaults_ActionScriptItemJPanel {} {
        my variable childActionScriptConditionJPanel newActionScriptConditionJPanel newActionScriptInputJPanel removeJPanel scriptItemJPanel
        set childActionScriptConditionJPanel {}
        set newActionScriptConditionJPanel {}
        set newActionScriptInputJPanel {}
        set removeJPanel {}
        set scriptItemJPanel {}
    }
    method initFields_ActionScriptItemJPanel {} {
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ActionScriptItemJPanel
        next
        my initComponents
    }
    

    method getNewActionScriptInputJPanel {} {
        return [my jget newActionScriptInputJPanel]
    }
    

    method setNewActionScriptInputJPanel {newActionScriptInputJPanel} {
        my jset newActionScriptInputJPanel $newActionScriptInputJPanel
    }
    

    method getRemoveJPanel {} {
        return [my jget removeJPanel]
    }
    

    method setRemoveJPanel {removeJPanel} {
        my jset removeJPanel $removeJPanel
    }
    

    method getScriptItemJPanel {} {
        return [my jget scriptItemJPanel]
    }
    

    method setScriptItemJPanel {scriptItemJPanel} {
        my jset scriptItemJPanel $scriptItemJPanel
    }
    

    method getNewActionScriptConditionJPanel {} {
        return [my jget newActionScriptConditionJPanel]
    }
    

    method setNewActionScriptConditionJPanel {newActionScriptConditionJPanel} {
        my jset newActionScriptConditionJPanel $newActionScriptConditionJPanel
    }
    

    method getChildActionScriptConditionJPanel {} {
        return [my jget childActionScriptConditionJPanel]
    }
    

    method setChildActionScriptConditionJPanel {childActionScriptConditionJPanel} {
        my jset childActionScriptConditionJPanel $childActionScriptConditionJPanel
    }
    

    method initComponents {} {
        my variable childActionScriptConditionJPanel newActionScriptConditionJPanel newActionScriptInputJPanel removeJPanel scriptItemJPanel
        my jset newActionScriptInputJPanel [::JPanel new]
        my jset childActionScriptConditionJPanel [::JPanel new]
        my jset newActionScriptConditionJPanel [::JPanel new]
        my jset scriptItemJPanel [::JPanel new]
        my jset removeJPanel [::JPanel new]
        $newActionScriptInputJPanel setLayout [::GridLayout new 1 0]
        set childActionScriptConditionJPanelLayout [::GroupLayout new $childActionScriptConditionJPanel]
        $childActionScriptConditionJPanel setLayout $childActionScriptConditionJPanelLayout
        $childActionScriptConditionJPanelLayout setHorizontalGroup [[$childActionScriptConditionJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 229 [::Short::staticGet_MAX_VALUE]]
        $childActionScriptConditionJPanelLayout setVerticalGroup [[$childActionScriptConditionJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 8 [::Short::staticGet_MAX_VALUE]]
        $newActionScriptConditionJPanel setLayout [::GridLayout new 1 0]
        $scriptItemJPanel setLayout [::GridLayout new 1 1]
        $removeJPanel setLayout [::GridLayout new 1 1]
        $removeJPanel setMinimumSize [::Dimension new 30 20]
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$layout createSequentialGroup] addComponent $scriptItemJPanel [::GroupLayout::staticGet_PREFERRED_SIZE] 167 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $removeJPanel [::GroupLayout::staticGet_DEFAULT_SIZE] 56 [::Short::staticGet_MAX_VALUE]]] addComponent $newActionScriptInputJPanel [::GroupLayout::staticGet_DEFAULT_SIZE] 229 [::Short::staticGet_MAX_VALUE]] addComponent $newActionScriptConditionJPanel [::GroupLayout::staticGet_DEFAULT_SIZE] 229 [::Short::staticGet_MAX_VALUE]] addComponent $childActionScriptConditionJPanel [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[$layout createSequentialGroup] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $scriptItemJPanel [::GroupLayout::staticGet_DEFAULT_SIZE] 31 [::Short::staticGet_MAX_VALUE]] addComponent $removeJPanel [[::GroupLayout::staticGet_Alignment] jget TRAILING] [::GroupLayout::staticGet_DEFAULT_SIZE] 31 [::Short::staticGet_MAX_VALUE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $childActionScriptConditionJPanel [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $newActionScriptConditionJPanel [::GroupLayout::staticGet_PREFERRED_SIZE] 28 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $newActionScriptInputJPanel [::GroupLayout::staticGet_PREFERRED_SIZE] 30 [::GroupLayout::staticGet_PREFERRED_SIZE]]]
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel} ::ActionScriptItemJPanel

namespace eval ::ActionScriptItemJPanel {
}


