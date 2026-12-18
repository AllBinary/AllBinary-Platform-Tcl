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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel ::MouseAdapter}

if {[info object isa class ::GenericProfileActionScriptJPanel]} {
    oo::define ::GenericProfileActionScriptJPanel superclass ::JPanel
} else {
oo::class create ::GenericProfileActionScriptJPanel {
    superclass ::JPanel
}
}

oo::define ::GenericProfileActionScriptJPanel {
    method initDefaults_GenericProfileActionScriptJPanel {} {
        my variable logUtil commonStrings defaultMutableTreeNode genericProfileActionScript actionScriptJTree jScrollPane1
        set logUtil {}
        set commonStrings {}
        set defaultMutableTreeNode {}
        set genericProfileActionScript {}
        set actionScriptJTree {}
        set jScrollPane1 {}
    }
    method initFields_GenericProfileActionScriptJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset defaultMutableTreeNode [::DefaultMutableTreeNode new "Root"]
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_GenericProfileActionScriptJPanel
        next
        my initFields_GenericProfileActionScriptJPanel
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my initComponents
    }
    

    method updateJTree {} {
        set defaultTreeModel [::DefaultTreeModel new [my getGenericProfileActionScript]]
        [my getActionScriptJTree] setModel $defaultTreeModel
        my repaint
        [my jget logUtil] putF "Updated UI" [self] "updateJTree"
    }
    

    method getGenericProfileActionScript {} {
        return [my jget genericProfileActionScript]
    }
    

    method setGenericProfileActionScript {genericProfileActionScript} {
        my jset genericProfileActionScript $genericProfileActionScript
    }
    

    method getActionScriptJTree {} {
        return [my jget actionScriptJTree]
    }
    

    method setActionScriptJTree {actionScriptJTree} {
        my jset actionScriptJTree $actionScriptJTree
    }
    

    method initComponents {} {
        my variable actionScriptJTree jScrollPane1
        my jset jScrollPane1 [::JScrollPane new]
        my jset actionScriptJTree [::JTree new]
        my setLayout [::GridLayout new 1 0]
        $actionScriptJTree setPreferredSize [::Dimension new 500 500]
        $actionScriptJTree addMouseListener [::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 new [self]]
        $jScrollPane1 setViewportView $actionScriptJTree
        my add $jScrollPane1
    }
    

    method actionScriptJTreeMouseReleased {evt} {
        set button [$evt getButton]
        if {[expr {$button == [::MouseEvent::staticGet_BUTTON3]}]} {
            set treePath [[my getActionScriptJTree] getSelectionPath]
            if {[expr {$treePath ne {}}]} {
                set anyType [$treePath getLastPathComponent]
                if {[jinstanceof $anyType ::CustomTreeNodeInterface]} {
                    set customTreeNodeInterface $anyType
                    set jPopupMenu [$customTreeNodeInterface getJPopupMenu]
                    $jPopupMenu show [$evt getSource] [$evt getX] [$evt getY]
                }
            }
        }
    }
    

    method actionScriptJTreeMouseClicked {evt} {
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel} ::GenericProfileActionScriptJPanel {::JTreeInterface}

namespace eval ::GenericProfileActionScriptJPanel {
}

if {[info object isa class ::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1]} {
    oo::define ::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 superclass ::MouseAdapter
} else {
oo::class create ::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 {
    superclass ::MouseAdapter
}
}

oo::define ::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 {
    method initDefaults_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1
            next
            my jset jouter $jouter
        }
        

        method mouseClicked {evt} {
            [my jget jouter] actionScriptJTreeMouseClicked $evt
        }
        

        method mouseReleased {evt} {
            [my jget jouter] actionScriptJTreeMouseReleased $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1} ::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1

namespace eval ::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 {
}


