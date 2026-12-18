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
# package org.allbinary.image.gui
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel}

if {[info object isa class ::ImageAnalysisResultsJPanel]} {
    oo::define ::ImageAnalysisResultsJPanel superclass ::JPanel
} else {
oo::class create ::ImageAnalysisResultsJPanel {
    superclass ::JPanel
}
}

oo::define ::ImageAnalysisResultsJPanel {
    method initDefaults_ImageAnalysisResultsJPanel {} {
        my variable avgBlueJTextField avgGreenJTextField avgRedJTextField jComboBox1 jLabel1 jLabel10 jLabel11 jLabel12 jLabel13 jLabel2 jLabel3 jLabel4 jLabel5 jLabel6 jLabel7 jLabel8 jLabel9 matchingPixelsJTextField maxBlueJTextField maxGreenJTextField maxRedJTextField minBlueJTextField minGreenJTextField minRedJTextField percentMatchingJTextField totalPixelsJTextField
        set avgBlueJTextField {}
        set avgGreenJTextField {}
        set avgRedJTextField {}
        set jComboBox1 {}
        set jLabel1 {}
        set jLabel10 {}
        set jLabel11 {}
        set jLabel12 {}
        set jLabel13 {}
        set jLabel2 {}
        set jLabel3 {}
        set jLabel4 {}
        set jLabel5 {}
        set jLabel6 {}
        set jLabel7 {}
        set jLabel8 {}
        set jLabel9 {}
        set matchingPixelsJTextField {}
        set maxBlueJTextField {}
        set maxGreenJTextField {}
        set maxRedJTextField {}
        set minBlueJTextField {}
        set minGreenJTextField {}
        set minRedJTextField {}
        set percentMatchingJTextField {}
        set totalPixelsJTextField {}
    }
    method initFields_ImageAnalysisResultsJPanel {} {
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {imageAnalysisResultsArray} {
        my initDefaults_ImageAnalysisResultsJPanel
        next
        my initComponents
        set imageAnalysisResults [$imageAnalysisResultsArray get 0]
        my updateImageColorRangeResults $imageAnalysisResults
    }
    

    method initComponents {} {
        my variable avgBlueJTextField avgGreenJTextField avgRedJTextField jComboBox1 jLabel1 jLabel10 jLabel11 jLabel12 jLabel13 jLabel2 jLabel3 jLabel4 jLabel5 jLabel6 jLabel7 jLabel8 jLabel9 matchingPixelsJTextField maxBlueJTextField maxGreenJTextField maxRedJTextField minBlueJTextField minGreenJTextField minRedJTextField percentMatchingJTextField totalPixelsJTextField
        my jset jLabel1 [::JLabel new]
        my jset jLabel2 [::JLabel new]
        my jset jLabel3 [::JLabel new]
        my jset percentMatchingJTextField [::JTextField new]
        my jset totalPixelsJTextField [::JTextField new]
        my jset matchingPixelsJTextField [::JTextField new]
        my jset jComboBox1 [::JComboBox new]
        my jset jLabel4 [::JLabel new]
        my jset jLabel5 [::JLabel new]
        my jset jLabel6 [::JLabel new]
        my jset jLabel7 [::JLabel new]
        my jset avgRedJTextField [::JTextField new]
        my jset avgGreenJTextField [::JTextField new]
        my jset avgBlueJTextField [::JTextField new]
        my jset minGreenJTextField [::JTextField new]
        my jset jLabel8 [::JLabel new]
        my jset jLabel9 [::JLabel new]
        my jset jLabel10 [::JLabel new]
        my jset minRedJTextField [::JTextField new]
        my jset minBlueJTextField [::JTextField new]
        my jset jLabel11 [::JLabel new]
        my jset jLabel12 [::JLabel new]
        my jset jLabel13 [::JLabel new]
        my jset maxRedJTextField [::JTextField new]
        my jset maxGreenJTextField [::JTextField new]
        my jset maxBlueJTextField [::JTextField new]
        $jLabel1 setText "Matching Pixels:"
        $jLabel2 setText "Total Pixels:"
        $jLabel3 setText "Percent Matching:"
        $percentMatchingJTextField setEditable false
        $totalPixelsJTextField setEditable false
        $matchingPixelsJTextField setEditable false
        $jComboBox1 setModel [::DefaultComboBoxModel new [jarrayfrom [list [[::CommonPhoneStrings::getInstance] jget ONE]] {ClassOrInterfaceType}]]
        $jComboBox1 setEnabled false
        $jLabel4 setText "Image:"
        $jLabel5 setText "Average Red:"
        $jLabel6 setText "Average Green:"
        $jLabel7 setText "Average Blue:"
        $avgRedJTextField setEditable false
        $avgGreenJTextField setEditable false
        $avgBlueJTextField setEditable false
        $minGreenJTextField setEditable false
        $jLabel8 setText "Min Red:"
        $jLabel9 setText "Min Green:"
        $jLabel10 setText "Min Blue:"
        $minRedJTextField setEditable false
        $minBlueJTextField setEditable false
        $jLabel11 setText "Max Red:"
        $jLabel12 setText "Max Green:"
        $jLabel13 setText "Max Blue:"
        $maxRedJTextField setEditable false
        $maxGreenJTextField setEditable false
        $maxBlueJTextField setEditable false
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[[[$layout createSequentialGroup] addContainerGap] addGroup [[[[[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $jLabel3] addComponent $jLabel2] addComponent $jLabel1] addComponent $jLabel5] addComponent $jLabel6] addComponent $jLabel7] addComponent $jLabel4]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $jComboBox1 [::GroupLayout::staticGet_PREFERRED_SIZE] 81 [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $avgBlueJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 81 [::Short::staticGet_MAX_VALUE]] addComponent $avgGreenJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 81 [::Short::staticGet_MAX_VALUE]] addComponent $avgRedJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 81 [::Short::staticGet_MAX_VALUE]] addComponent $totalPixelsJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 81 [::Short::staticGet_MAX_VALUE]] addComponent $percentMatchingJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 81 [::Short::staticGet_MAX_VALUE]] addComponent $matchingPixelsJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 81 [::Short::staticGet_MAX_VALUE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $jLabel12] addComponent $jLabel13] addComponent $jLabel8] addComponent $jLabel9] addComponent $jLabel10] addComponent $jLabel11]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $minRedJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 82 [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $maxGreenJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 82 [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $minGreenJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 82 [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $minBlueJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 82 [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $maxRedJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 82 [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $maxBlueJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 82 [::GroupLayout::staticGet_PREFERRED_SIZE]]] addContainerGap 18 [::Short::staticGet_MAX_VALUE]]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[[[[[[[$layout createSequentialGroup] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel4] addComponent $jComboBox1 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel1] addComponent $matchingPixelsJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel8] addComponent $minRedJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel2] addComponent $totalPixelsJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel9] addComponent $minGreenJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel3] addComponent $percentMatchingJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel10] addComponent $minBlueJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel5] addComponent $avgRedJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel11] addComponent $maxRedJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel6] addComponent $avgGreenJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $maxGreenJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel12]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel7] addComponent $avgBlueJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel13] addComponent $maxBlueJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]]]
    }
    

    method updateImageColorRangeResults {imageAnalysisResults} {
        set imageColorRangeResults [$imageAnalysisResults getImageColorRangeResults]
        [my jget matchingPixelsJTextField] setText [jstr [$imageColorRangeResults getMatchingPixelsChecked]]
        [my jget totalPixelsJTextField] setText [jstr [$imageColorRangeResults getTotalPixelsChecked]]
        [my jget percentMatchingJTextField] setText [jstr [$imageColorRangeResults getPercent]]
        set imageColorResults [$imageAnalysisResults getImageColorResults]
        [my jget avgRedJTextField] setText [jstr [[$imageColorResults getColorAverage] getAvgRed]]
        [my jget avgGreenJTextField] setText [jstr [[$imageColorResults getColorAverage] getAvgGreen]]
        [my jget avgBlueJTextField] setText [jstr [[$imageColorResults getColorAverage] getAvgBlue]]
        [my jget minRedJTextField] setText [jstr [[$imageColorResults getColorRange] getMinRed]]
        [my jget minGreenJTextField] setText [jstr [[$imageColorResults getColorRange] getMinGreen]]
        [my jget minBlueJTextField] setText [jstr [[$imageColorResults getColorRange] getMinBlue]]
        [my jget maxRedJTextField] setText [jstr [[$imageColorResults getColorRange] getMaxRed]]
        [my jget maxGreenJTextField] setText [jstr [[$imageColorResults getColorRange] getMaxGreen]]
        [my jget maxBlueJTextField] setText [jstr [[$imageColorResults getColorRange] getMaxBlue]]
    }
}
jregisterclass {org.allbinary.image.gui.ImageAnalysisResultsJPanel} ::ImageAnalysisResultsJPanel

namespace eval ::ImageAnalysisResultsJPanel {
}


