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
# package org.allbinary.input.automation.actions.script.condition
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel}

if {[info object isa class ::ColorAtActionScriptConditionJPanel]} {
    oo::define ::ColorAtActionScriptConditionJPanel superclass ::JPanel
} else {
oo::class create ::ColorAtActionScriptConditionJPanel {
    superclass ::JPanel
}
}

oo::define ::ColorAtActionScriptConditionJPanel {
    method initDefaults_ColorAtActionScriptConditionJPanel {} {
        my variable logUtil commonStrings colorAtActionScriptConditionInterface blueJLabel colorAtActionJButton colorAtActionJDialog colorAtXJTextField colorAtYJTextField colorRangeJLabel greenJLabel jLabel1 locationJLabel maxBlueJTextField maxGreenJTextField maxJLabel maxRedJTextField minBlueJTextField minGreenJTextField minJLabel minRedJTextField okJButton redJLabel titleJLabel xJLabel yJLabel
        set logUtil {}
        set commonStrings {}
        set colorAtActionScriptConditionInterface {}
        set blueJLabel {}
        set colorAtActionJButton {}
        set colorAtActionJDialog {}
        set colorAtXJTextField {}
        set colorAtYJTextField {}
        set colorRangeJLabel {}
        set greenJLabel {}
        set jLabel1 {}
        set locationJLabel {}
        set maxBlueJTextField {}
        set maxGreenJTextField {}
        set maxJLabel {}
        set maxRedJTextField {}
        set minBlueJTextField {}
        set minGreenJTextField {}
        set minJLabel {}
        set minRedJTextField {}
        set okJButton {}
        set redJLabel {}
        set titleJLabel {}
        set xJLabel {}
        set yJLabel {}
    }
    method initFields_ColorAtActionScriptConditionJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {colorAtActionScriptConditionInterface} {
        my initDefaults_ColorAtActionScriptConditionJPanel
        next
        my initFields_ColorAtActionScriptConditionJPanel
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my initComponents
        my jset colorAtActionScriptConditionInterface $colorAtActionScriptConditionInterface
        my set
    }
    

    method set {} {
        my variable colorAtActionScriptConditionInterface
        set colorRangeInterface [$colorAtActionScriptConditionInterface getColorRangeInterface]
        [my getMinRedJTextField] setText [jstr [$colorRangeInterface getMinRed]]
        [my getMaxRedJTextField] setText [jstr [$colorRangeInterface getMaxRed]]
        [my getMinGreenJTextField] setText [jstr [$colorRangeInterface getMinGreen]]
        [my getMaxGreenJTextField] setText [jstr [$colorRangeInterface getMaxGreen]]
        [my getMinBlueJTextField] setText [jstr [$colorRangeInterface getMinBlue]]
        [my getMaxBlueJTextField] setText [jstr [$colorRangeInterface getMaxBlue]]
        [my getColorAtXJTextField] setText [jstr [[$colorAtActionScriptConditionInterface getPoint] jget x]]
        [my getColorAtYJTextField] setText [jstr [[$colorAtActionScriptConditionInterface getPoint] jget y]]
        $colorAtActionScriptConditionInterface log
    }
    

    method update {} {
        my variable colorAtActionScriptConditionInterface
        set colorRangeInterface [$colorAtActionScriptConditionInterface getColorRangeInterface]
        $colorRangeInterface setMinRed [junbox [jstr [[my getMinRedJTextField] getText]] intValue]
        $colorRangeInterface setMaxRed [junbox [jstr [[my getMaxRedJTextField] getText]] intValue]
        $colorRangeInterface setMinGreen [junbox [jstr [[my getMinGreenJTextField] getText]] intValue]
        $colorRangeInterface setMaxGreen [junbox [jstr [[my getMaxGreenJTextField] getText]] intValue]
        $colorRangeInterface setMinBlue [junbox [jstr [[my getMinBlueJTextField] getText]] intValue]
        $colorRangeInterface setMaxBlue [junbox [jstr [[my getMaxBlueJTextField] getText]] intValue]
        set xString [[my getColorAtXJTextField] getText]
        if {[expr {[expr {![[::StringValidationUtil::getInstance] isEmpty $xString]}] && [[::StringValidationUtil::getInstance] isNumber $xString]}]} {
            [$colorAtActionScriptConditionInterface getPoint] jset x [string trim $xString]
        }
        set yString [[my getColorAtYJTextField] getText]
        if {[expr {[expr {![[::StringValidationUtil::getInstance] isEmpty $yString]}] && [[::StringValidationUtil::getInstance] isNumber $yString]}]} {
            [$colorAtActionScriptConditionInterface getPoint] jset y [string trim $xString]
        }
        $colorAtActionScriptConditionInterface log
    }
    

    method getColorAtXJTextField {} {
        return [my jget colorAtXJTextField]
    }
    

    method setColorAtXJTextField {colorAtXJTextField} {
        my jset colorAtXJTextField $colorAtXJTextField
    }
    

    method getColorAtYJTextField {} {
        return [my jget colorAtYJTextField]
    }
    

    method setColorAtYJTextField {colorAtYJTextField} {
        my jset colorAtYJTextField $colorAtYJTextField
    }
    

    method getMaxBlueJTextField {} {
        return [my jget maxBlueJTextField]
    }
    

    method setMaxBlueJTextField {maxBlueJTextField} {
        my jset maxBlueJTextField $maxBlueJTextField
    }
    

    method getMaxGreenJTextField {} {
        return [my jget maxGreenJTextField]
    }
    

    method setMaxGreenJTextField {maxGreenJTextField} {
        my jset maxGreenJTextField $maxGreenJTextField
    }
    

    method getMaxRedJTextField {} {
        return [my jget maxRedJTextField]
    }
    

    method setMaxRedJTextField {maxRedJTextField} {
        my jset maxRedJTextField $maxRedJTextField
    }
    

    method getMinBlueJTextField {} {
        return [my jget minBlueJTextField]
    }
    

    method setMinBlueJTextField {minBlueJTextField} {
        my jset minBlueJTextField $minBlueJTextField
    }
    

    method getMinGreenJTextField {} {
        return [my jget minGreenJTextField]
    }
    

    method setMinGreenJTextField {minGreenJTextField} {
        my jset minGreenJTextField $minGreenJTextField
    }
    

    method getMinRedJTextField {} {
        return [my jget minRedJTextField]
    }
    

    method setMinRedJTextField {minRedJTextField} {
        my jset minRedJTextField $minRedJTextField
    }
    

    method getYJLabel {} {
        return [my jget yJLabel]
    }
    

    method setYJLabel {yJLabel} {
        my jset yJLabel $yJLabel
    }
    

    method getColorAtActionJDialog {} {
        return [my jget colorAtActionJDialog]
    }
    

    method setColorAtActionJDialog {colorAtActionJDialog} {
        my jset colorAtActionJDialog $colorAtActionJDialog
    }
    

    method initComponents {} {
        my variable blueJLabel colorAtActionJButton colorAtActionJDialog colorAtXJTextField colorAtYJTextField colorRangeJLabel greenJLabel jLabel1 locationJLabel maxBlueJTextField maxGreenJTextField maxJLabel maxRedJTextField minBlueJTextField minGreenJTextField minJLabel minRedJTextField okJButton redJLabel titleJLabel xJLabel yJLabel
        my jset colorAtActionJDialog [::JDialog new]
        my jset titleJLabel [::JLabel new]
        my jset locationJLabel [::JLabel new]
        my jset colorAtXJTextField [::JTextField new]
        my jset xJLabel [::JLabel new]
        my jset yJLabel [::JLabel new]
        my jset colorAtYJTextField [::JTextField new]
        my jset colorRangeJLabel [::JLabel new]
        my jset redJLabel [::JLabel new]
        my jset minJLabel [::JLabel new]
        my jset maxJLabel [::JLabel new]
        my jset greenJLabel [::JLabel new]
        my jset blueJLabel [::JLabel new]
        my jset minRedJTextField [::JTextField new]
        my jset maxRedJTextField [::JTextField new]
        my jset maxGreenJTextField [::JTextField new]
        my jset minBlueJTextField [::JTextField new]
        my jset maxBlueJTextField [::JTextField new]
        my jset okJButton [::JButton new]
        my jset minGreenJTextField [::JTextField new]
        my jset colorAtActionJButton [::JButton new]
        my jset jLabel1 [::JLabel new]
        $colorAtActionJDialog setMinimumSize [::Dimension new 350 250]
        $titleJLabel setText "              Color At Action Options            "
        $locationJLabel setText "Location:"
        $xJLabel setText "X:"
        $yJLabel setText "Y:"
        $colorRangeJLabel setText "Color Range"
        $redJLabel setText "Red:"
        $minJLabel setText "Minimum"
        $maxJLabel setText "Maximum"
        $greenJLabel setText "Green:"
        $blueJLabel setText "Blue:"
        $okJButton setText "OK"
        $okJButton addActionListener [::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 new [self]]
        set colorAtActionJDialogLayout [::GroupLayout new [$colorAtActionJDialog getContentPane]]
        [$colorAtActionJDialog getContentPane] setLayout $colorAtActionJDialogLayout
        $colorAtActionJDialogLayout setHorizontalGroup [[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$colorAtActionJDialogLayout createSequentialGroup] addContainerGap] addGroup [[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[$colorAtActionJDialogLayout createSequentialGroup] addGroup [[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING]] addComponent $okJButton] addGroup [[[[$colorAtActionJDialogLayout createSequentialGroup] addGroup [[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING] false] addGroup [[[$colorAtActionJDialogLayout createSequentialGroup] addGroup [[[[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $blueJLabel] addComponent $greenJLabel] addComponent $redJLabel] addComponent $colorRangeJLabel]] addGap 29 29 29]] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[[[$colorAtActionJDialogLayout createSequentialGroup] addComponent $locationJLabel] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addComponent $xJLabel] addGap 18 18 18]]] addGroup [[[[[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $minBlueJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 40 [::Short::staticGet_MAX_VALUE]] addComponent $minGreenJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 40 [::Short::staticGet_MAX_VALUE]] addComponent $minJLabel [[::GroupLayout::staticGet_Alignment] jget TRAILING] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addComponent $minRedJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 40 [::Short::staticGet_MAX_VALUE]] addComponent $colorAtXJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 40 [::Short::staticGet_MAX_VALUE]]] addGap 16 16 16]]] addGap 6 6 6] addComponent $yJLabel] addGap 24 24 24] addGroup [[[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING]] addComponent $maxJLabel [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addGroup [[::GroupLayout::staticGet_Alignment] jget LEADING] [[[$colorAtActionJDialogLayout createSequentialGroup] addGap 1 1 1] addGroup [[[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING] false] addComponent $maxBlueJTextField [[::GroupLayout::staticGet_Alignment] jget TRAILING]] addComponent $maxRedJTextField [[::GroupLayout::staticGet_Alignment] jget TRAILING] [::GroupLayout::staticGet_DEFAULT_SIZE] 43 [::Short::staticGet_MAX_VALUE]] addComponent $maxGreenJTextField [[::GroupLayout::staticGet_Alignment] jget TRAILING] [::GroupLayout::staticGet_PREFERRED_SIZE] 43 [::GroupLayout::staticGet_PREFERRED_SIZE]]]] addComponent $colorAtYJTextField [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] 44 [::Short::staticGet_MAX_VALUE]]] addGap 22 22 22]] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[$colorAtActionJDialogLayout createSequentialGroup] addComponent $titleJLabel] addGap 33 33 33]]]]
        $colorAtActionJDialogLayout setVerticalGroup [[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[$colorAtActionJDialogLayout createSequentialGroup] addContainerGap] addComponent $titleJLabel] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[[[[[[$colorAtActionJDialogLayout createSequentialGroup] addGap 15 15 15] addGroup [[[[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $xJLabel] addComponent $locationJLabel] addComponent $colorAtXJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $yJLabel]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $minJLabel] addComponent $colorRangeJLabel]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $minRedJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $redJLabel]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $greenJLabel] addComponent $minGreenJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$colorAtActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $blueJLabel] addComponent $minBlueJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 17 [::Short::staticGet_MAX_VALUE]] addComponent $okJButton]] addGroup [[[[[[[[[[[$colorAtActionJDialogLayout createSequentialGroup] addGap 14 14 14] addComponent $colorAtYJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $maxJLabel] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $maxRedJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $maxGreenJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $maxBlueJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]]] addContainerGap]]
        my setPreferredSize [::Dimension new 100 0]
        $colorAtActionJButton setText "Edit"
        $colorAtActionJButton addActionListener [::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 new [self]]
        $jLabel1 setText "Color At:"
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$layout createSequentialGroup] addComponent $jLabel1] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 15 [::Short::staticGet_MAX_VALUE]] addComponent $colorAtActionJButton]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel1] addComponent $colorAtActionJButton]]
    }
    

    method okJButtonActionPerformed {evt} {
        my update
        [my getColorAtActionJDialog] setVisible false
    }
    

    method colorAtActionJButtonActionPerformed {evt} {
        [my getColorAtActionJDialog] setVisible true
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel} ::ColorAtActionScriptConditionJPanel

namespace eval ::ColorAtActionScriptConditionJPanel {
}

if {[info object isa class ::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1]} {
    oo::define ::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 {
    method initDefaults_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] okJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1} ::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2]} {
    oo::define ::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 {
    method initDefaults_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] colorAtActionJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2} ::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 {
}


