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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel ::KeyAdapter}

if {[info object isa class ::ImageUnifierJPanel]} {
    oo::define ::ImageUnifierJPanel superclass ::JPanel
} else {
oo::class create ::ImageUnifierJPanel {
    superclass ::JPanel
}
}

oo::define ::ImageUnifierJPanel {
    method initDefaults_ImageUnifierJPanel {} {
        my variable logUtil commonStrings imageStrings imagesRatioUtil imageProcessorInput icon imageUnifierProperties result isImageFillIn avgRatioJTextField cellHeightJTextField cellRatioJTextField cellWidthJTextField columnsJTextField downJButton fudgeItJButton imageJList jButton1 jButton2 jButtonOrder jLabel1 jLabel2 jLabel3 jLabel4 jLabel5 jLabel6 jPanel1 jScrollPane1 jScrollPane2 rowsJTextField upJButton
        set logUtil {}
        set commonStrings {}
        set imageStrings {}
        set imagesRatioUtil {}
        set imageProcessorInput {}
        set icon {}
        set imageUnifierProperties {}
        set result {}
        set isImageFillIn false
        set avgRatioJTextField {}
        set cellHeightJTextField {}
        set cellRatioJTextField {}
        set cellWidthJTextField {}
        set columnsJTextField {}
        set downJButton {}
        set fudgeItJButton {}
        set imageJList {}
        set jButton1 {}
        set jButton2 {}
        set jButtonOrder {}
        set jLabel1 {}
        set jLabel2 {}
        set jLabel3 {}
        set jLabel4 {}
        set jLabel5 {}
        set jLabel6 {}
        set jPanel1 {}
        set jScrollPane1 {}
        set jScrollPane2 {}
        set rowsJTextField {}
        set upJButton {}
    }
    method initFields_ImageUnifierJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset imageStrings [::ImageStrings::getInstance]
        my jset imagesRatioUtil [::ImagesRatioUtil::getInstance]
        
        
        
        
        my jset isImageFillIn true
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {imageProcessorInput} {
        my initDefaults_ImageUnifierJPanel
        next
        my initFields_ImageUnifierJPanel
        my initComponents
        my setImageProcessorInput $imageProcessorInput
    }
    
    method init {args} {
        if {[llength $args] == 0} {
        my variable commonStrings icon
        try {
            set imageProcessorInput [my getImageProcessorInput]
            set bufferedImageArray [$imageProcessorInput getBufferedImageArray]
            my jset icon [jarray [$bufferedImageArray length] {} {ClassOrInterfaceType}]
            set defaultListModel [::DefaultListModel new]
            for {set index 0} {[expr {$index < [$bufferedImageArray length]}]} {jpostincr index 1} {
                set width [[$bufferedImageArray get $index] getWidth]
                set height [[$bufferedImageArray get $index] getHeight]
                set newWidth 52
                set oldRatio [expr {$width / $height}]
                set newHeight [jint [jd2i [expr {[expr {double($newWidth)}] / $oldRatio}]]]
                set iconBufferedImage [[::ImageUtil::getInstance] createBufferedImage [$bufferedImageArray get $index] $newWidth $newHeight true]
                $icon set $index [::ImageIconUnique new $iconBufferedImage $index]
                $defaultListModel addElement [$icon get $index]
            }
            [my jget imageJList] setModel $defaultListModel
            my updateOnPropertiesChange
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget INIT] $e
        }
            return
        }
        return [next {*}$args]
    }
    
    method updateImage {args} {
        if {[llength $args] == 0} {
        my variable imagesRatioUtil imageUnifierProperties fudgeItJButton
        try {
            set bufferedImageArray [[my getImageProcessorInput] getBufferedImageArray]
            set tempBufferedImageArray [jarray [$bufferedImageArray length] {} {ClassOrInterfaceType}]
            for {set index 0} {[expr {$index < [$bufferedImageArray length]}]} {jpostincr index 1} {
                set indexedImageIcon [[[my jget imageJList] getModel] getElementAt $index]
                set bufferedImage [[::ImageUtil::getInstance] createBufferedImage [$bufferedImageArray get [$indexedImageIcon getId]] [[$imageUnifierProperties getImageUnifierCell] getWidth] [[$imageUnifierProperties getImageUnifierCell] getHeight] false]
                $tempBufferedImageArray set $index $bufferedImage
            }
            set totalImages [expr {[$imageUnifierProperties getRows] * [$imageUnifierProperties getColumns]}]
            set averageRatio [$imagesRatioUtil getAverage $tempBufferedImageArray $totalImages]
            set averageRatioString [jstr $averageRatio]
            if {[expr {[string length $averageRatioString] > 4}]} {
                set averageRatioString [jsubstring $averageRatioString 0 4]
            }
            [my jget avgRatioJTextField] setText $averageRatioString
            $fudgeItJButton setEnabled false
            if {[expr {![$imagesRatioUtil isEqual $tempBufferedImageArray $totalImages]}]} {
                if {[my jget isImageFillIn]} {
                    $fudgeItJButton setEnabled true
                }
            }
            my updateImage $tempBufferedImageArray
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "updateImage" $e
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args tempBufferedImageArray
        my variable result
        my jset result [[::ImageUnifierUtil::getInstance] getImage $tempBufferedImageArray [my jget imageUnifierProperties]]
        set image [::ImageIcon new $result]
        set label [::JLabel new $image]
        [[my jget jScrollPane2] getViewport] add $label
        my updateUI
            return
        }
        return [next {*}$args]
    }
    

    method updateImageWithFudgedImages {} {
        my variable imagesRatioUtil imageUnifierProperties
        try {
            set bufferedImageArray [[my getImageProcessorInput] getBufferedImageArray]
            set tempBufferedImageArray [jarray [$bufferedImageArray length] {} {ClassOrInterfaceType}]
            for {set index 0} {[expr {$index < [$bufferedImageArray length]}]} {jpostincr index 1} {
                set indexedImageIcon [[[my jget imageJList] getModel] getElementAt $index]
                set bufferedImage [[::ImageUtil::getInstance] createBufferedImage [$bufferedImageArray get [$indexedImageIcon getId]] [[$imageUnifierProperties getImageUnifierCell] getWidth] [[$imageUnifierProperties getImageUnifierCell] getHeight] false]
                $tempBufferedImageArray set $index $bufferedImage
            }
            set totalImages [expr {[$imageUnifierProperties getRows] * [$imageUnifierProperties getColumns]}]
            set averageRatio [$imagesRatioUtil getAverage $tempBufferedImageArray $totalImages]
            set fudgedBufferedImageArray [$imagesRatioUtil fudge $tempBufferedImageArray $totalImages $averageRatio]
            my updateImage $fudgedBufferedImageArray
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "updateImageWithFudgedImages" $e
        }
    }
    
    

    method updateOnPropertiesChange {} {
        my variable imageUnifierProperties cellHeightJTextField cellWidthJTextField columnsJTextField rowsJTextField
        if {[expr {[expr {[expr {[expr {[[$rowsJTextField getText] length] > 0}] && [expr {[[$columnsJTextField getText] length] > 0}]}] && [expr {[[$cellWidthJTextField getText] length] > 0}]}] && [expr {[[$cellHeightJTextField getText] length] > 0}]}]} {
            my jset imageUnifierProperties [::ImageUnifierProperties new]
            $imageUnifierProperties setRows [$rowsJTextField getText]
            $imageUnifierProperties setColumns [$columnsJTextField getText]
            set imageUnifierCell [::ImageUnifierCell new [$cellWidthJTextField getText] [$cellHeightJTextField getText]]
            $imageUnifierProperties setImageUnifierCell $imageUnifierCell
            set cellRatio [expr {[expr {double([$imageUnifierCell getWidth])}] / [$imageUnifierCell getHeight]}]
            set cellRatioString [jstr $cellRatio]
            if {[expr {[string length $cellRatioString] > 4}]} {
                set cellRatioString [jsubstring $cellRatioString 0 4]
            }
            [my jget cellRatioJTextField] setText $cellRatioString
            my updateImage
        }
    }
    

    method initComponents {} {
        my variable avgRatioJTextField cellHeightJTextField cellRatioJTextField cellWidthJTextField columnsJTextField downJButton fudgeItJButton imageJList jButton1 jButton2 jButtonOrder jLabel1 jLabel2 jLabel3 jLabel4 jLabel5 jLabel6 jPanel1 jScrollPane1 jScrollPane2 rowsJTextField upJButton
        set commonPhoneStrings [::CommonPhoneStrings::getInstance]
        my jset jScrollPane1 [::JScrollPane new]
        my jset imageJList [::JList new]
        my jset jScrollPane2 [::JScrollPane new]
        my jset jPanel1 [::JPanel new]
        my jset jButton1 [::JButton new]
        my jset upJButton [::JButton new]
        my jset downJButton [::JButton new]
        my jset fudgeItJButton [::JButton new]
        my jset jLabel2 [::JLabel new]
        my jset columnsJTextField [::JTextField new]
        my jset jLabel1 [::JLabel new]
        my jset rowsJTextField [::JTextField new]
        my jset jLabel3 [::JLabel new]
        my jset cellWidthJTextField [::JTextField new]
        my jset jLabel4 [::JLabel new]
        my jset cellHeightJTextField [::JTextField new]
        my jset jLabel5 [::JLabel new]
        my jset cellRatioJTextField [::JTextField new]
        my jset jLabel6 [::JLabel new]
        my jset avgRatioJTextField [::JTextField new]
        my jset jButton2 [::JButton new]
        my jset jButtonOrder [::JButton new]
        my setMinimumSize [::Dimension new 500 375]
        my setPreferredSize [::Dimension new 0 0]
        $imageJList setMinimumSize [::Dimension new 50 0]
        $jScrollPane1 setViewportView $imageJList
        $jButton1 setText "Save"
        $jButton1 addActionListener [::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 new [self]]
        $upJButton setText "Up"
        $upJButton addActionListener [::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 new [self]]
        $downJButton setText "Down"
        $downJButton addActionListener [::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 new [self]]
        $fudgeItJButton setText "Fudge It!"
        $fudgeItJButton addActionListener [::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 new [self]]
        $jLabel2 setText "Columns:"
        $columnsJTextField setText [$commonPhoneStrings jget TWO]
        $columnsJTextField addActionListener [::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 new [self]]
        $columnsJTextField addPropertyChangeListener [::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 new [self]]
        $columnsJTextField addKeyListener [::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 new [self]]
        $jLabel1 setText "Rows:"
        $rowsJTextField setText [$commonPhoneStrings jget TWO]
        $rowsJTextField addActionListener [::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 new [self]]
        $jLabel3 setText "Cell Width:"
        $cellWidthJTextField setText "200"
        $cellWidthJTextField addActionListener [::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 new [self]]
        $jLabel4 setText "Cell Height:"
        $cellHeightJTextField setText "150"
        $cellHeightJTextField addActionListener [::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 new [self]]
        $jLabel5 setText "Cell Ratio:"
        $cellRatioJTextField setEditable false
        $jLabel6 setText "Avg Image Ratio:"
        $avgRatioJTextField setEditable false
        $jButton2 setText [[my jget commonStrings] jget UPDATE]
        $jButton2 addActionListener [::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 new [self]]
        $jButtonOrder setText "Order"
        $jButtonOrder addActionListener [::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 new [self]]
        set jPanel1Layout [::GroupLayout new $jPanel1]
        $jPanel1 setLayout $jPanel1Layout
        $jPanel1Layout setHorizontalGroup [[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[[$jPanel1Layout createSequentialGroup] addContainerGap] addGroup [[[[[[[[[[[[[[[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING]] addComponent $jButton1 [::GroupLayout::staticGet_DEFAULT_SIZE] 151 [::Short::staticGet_MAX_VALUE]] addGroup [[[[$jPanel1Layout createSequentialGroup] addComponent $upJButton [::GroupLayout::staticGet_PREFERRED_SIZE] 71 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 10 [::Short::staticGet_MAX_VALUE]] addComponent $downJButton [::GroupLayout::staticGet_PREFERRED_SIZE] 70 [::GroupLayout::staticGet_PREFERRED_SIZE]]] addComponent $fudgeItJButton [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] 151 [::Short::staticGet_MAX_VALUE]] addGroup [[::GroupLayout::staticGet_Alignment] jget LEADING] [[[$jPanel1Layout createSequentialGroup] addComponent $jLabel3] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 99 [::GroupLayout::staticGet_PREFERRED_SIZE]]] addGroup [[::GroupLayout::staticGet_Alignment] jget LEADING] [[[$jPanel1Layout createSequentialGroup] addComponent $jLabel4] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 96 [::GroupLayout::staticGet_PREFERRED_SIZE]]] addComponent $avgRatioJTextField [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] 151 [::Short::staticGet_MAX_VALUE]] addComponent $jLabel6 [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] 151 [::Short::staticGet_MAX_VALUE]] addComponent $cellRatioJTextField [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] 151 [::Short::staticGet_MAX_VALUE]] addComponent $jLabel5 [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] 151 [::Short::staticGet_MAX_VALUE]] addComponent $cellHeightJTextField [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] 151 [::Short::staticGet_MAX_VALUE]] addComponent $cellWidthJTextField [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] 151 [::Short::staticGet_MAX_VALUE]] addComponent $jButton2 [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] 151 [::Short::staticGet_MAX_VALUE]] addGroup [[::GroupLayout::staticGet_Alignment] jget LEADING] [[[[$jPanel1Layout createSequentialGroup] addGroup [[[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $jLabel2] addComponent $jLabel1]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $rowsJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 103 [::Short::staticGet_MAX_VALUE]] addGroup [[[$jPanel1Layout createSequentialGroup] addComponent $columnsJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 102 [::Short::staticGet_MAX_VALUE]] addGap 1 1 1]]]] addComponent $jButtonOrder [::GroupLayout::staticGet_DEFAULT_SIZE] 151 [::Short::staticGet_MAX_VALUE]]] addContainerGap]]
        $jPanel1Layout setVerticalGroup [[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[$jPanel1Layout createSequentialGroup] addContainerGap] addComponent $jButton1] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $upJButton] addComponent $downJButton]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jButtonOrder] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $fudgeItJButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel2] addComponent $columnsJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel1] addComponent $rowsJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel3] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $cellWidthJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel4] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $cellHeightJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jButton2] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel5] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addComponent $cellRatioJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addGap 7 7 7] addComponent $jLabel6] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $avgRatioJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addGap 66 66 66]]
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[$layout createSequentialGroup] addComponent $jScrollPane1 [::GroupLayout::staticGet_PREFERRED_SIZE] 84 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jPanel1 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jScrollPane2 [::GroupLayout::staticGet_DEFAULT_SIZE] 527 [::Short::staticGet_MAX_VALUE]]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[$layout createSequentialGroup] addGroup [[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING]] addComponent $jPanel1 [[::GroupLayout::staticGet_Alignment] jget LEADING] 0 445 [::Short::staticGet_MAX_VALUE]] addComponent $jScrollPane2 [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] 445 [::Short::staticGet_MAX_VALUE]] addComponent $jScrollPane1 [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] 445 [::Short::staticGet_MAX_VALUE]]] addContainerGap]]
    }
    

    method jButton2ActionPerformed {evt} {
        my updateOnPropertiesChange
    }
    

    method columnsJTextFieldKeyPressed {evt} {
    }
    

    method columnsJTextFieldKeyTyped {evt} {
    }
    

    method columnsJTextFieldPropertyChange {evt} {
    }
    

    method fudgeItJButtonActionPerformed {evt} {
        my updateImageWithFudgedImages
    }
    

    method cellHeightJTextFieldActionPerformed {evt} {
        my updateOnPropertiesChange
    }
    

    method cellWidthJTextFieldActionPerformed {evt} {
        my updateOnPropertiesChange
    }
    

    method columnsJTextFieldActionPerformed {evt} {
        my updateOnPropertiesChange
    }
    

    method rowsJTextFieldActionPerformed {evt} {
        my updateOnPropertiesChange
    }
    

    method jButton1ActionPerformed {evt} {
        my variable logUtil imageStrings imageUnifierProperties
        try {
            set fileArray [[my jget imageProcessorInput] getFiles]
            set file [$fileArray get 0]
            set filePath [$file getAbsolutePath]
            set extensionIndex [jstringfind $filePath [$imageStrings jget PNG_EXTENSION] first]
            set filePath [jstr [[[[[[[[::StringMaker new] append [jsubstring $filePath 0 $extensionIndex]] append [[::CommonSeps::getInstance] jget UNDERSCORE]] appendint [jint [$imageUnifierProperties getColumns]]] append "_By_"] appendint [jint [$imageUnifierProperties getRows]]] append "_Unified"] append [$imageStrings jget PNG_EXTENSION]]]
            $logUtil putF [string cat "New File Path: " $filePath] [self] [[::StringUtil::getInstance] jget EMPTY_STRING]
            set outputFile [::File new $filePath]
            [::ImagePersistanceUtil::getInstance] saveWithBatik [::FileWrapperUtil::wrapFile $outputFile] [my jget result]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "jButton1ActionPerformed" $e
        }
    }
    

    method downJButtonActionPerformed {evt} {
        my variable imageJList
        set index [$imageJList getSelectedIndex]
        set defaultListModel [$imageJList getModel]
        if {[expr {[expr {$index >= 0}] && [expr {[jint [expr {$index + 1}]] < [$defaultListModel size]}]}]} {
            set indexedImageIcon [$defaultListModel remove $index]
            $defaultListModel insertElementAt $indexedImageIcon [jint [expr {$index + 1}]]
            $imageJList setSelectedIndex [jint [expr {$index + 1}]]
            my updateImage
        }
    }
    

    method upJButtonActionPerformed {evt} {
        my variable imageJList
        set index [$imageJList getSelectedIndex]
        if {[expr {$index > 0}]} {
            set defaultListModel [$imageJList getModel]
            set indexedImageIcon [$defaultListModel remove $index]
            $defaultListModel insertElementAt $indexedImageIcon [jint [expr {$index - 1}]]
            $imageJList setSelectedIndex [jint [expr {$index - 1}]]
            my updateImage
        }
    }
    

    method jButtonOrderActionPerformed {evt} {
        my variable imageJList
        set defaultListModel [$imageJList getModel]
        set size [$defaultListModel size]
        set last [jint [expr {$size - 1}]]
        for {set index $last} {[expr {$index >= 0}]} {jpostincr index -1} {
            set indexedImageIcon [$defaultListModel remove $last]
            $defaultListModel insertElementAt $indexedImageIcon [jint [expr {$last - $index}]]
        }
        if {[expr {$size > 0}]} {
            $imageJList setSelectedIndex 0
            my updateImage
        }
    }
    

    method getImageProcessorInput {} {
        return [my jget imageProcessorInput]
    }
    

    method setImageProcessorInput {imageProcessorInput} {
        my jset imageProcessorInput $imageProcessorInput
        my init
    }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel} ::ImageUnifierJPanel {::ImageProcessorInputCompositeInterface}

namespace eval ::ImageUnifierJPanel {
}

if {[info object isa class ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1]} {
    oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 {
    method initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] jButton1ActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1} ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2]} {
    oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 {
    method initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] upJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2} ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3]} {
    oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 {
    method initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] downJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3} ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 {::ActionListener}

namespace eval ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 {
}

if {[info object isa class ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4]} {
    oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 superclass ::JObject
} else {
oo::class create ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 {
    superclass ::JObject
}
}

oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 {
    method initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] fudgeItJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4} ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 {::ActionListener}

namespace eval ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 {
}

if {[info object isa class ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5]} {
    oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 superclass ::JObject
} else {
oo::class create ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 {
    superclass ::JObject
}
}

oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 {
    method initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] columnsJTextFieldActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5} ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 {::ActionListener}

namespace eval ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 {
}

if {[info object isa class ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6]} {
    oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 superclass ::JObject
} else {
oo::class create ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 {
    superclass ::JObject
}
}

oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 {
    method initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6
        next
            my jset jouter $jouter
        }
        

        method propertyChange {evt} {
            [my jget jouter] columnsJTextFieldPropertyChange $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6} ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 {::PropertyChangeListener}

namespace eval ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 {
}

if {[info object isa class ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7]} {
    oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 superclass ::KeyAdapter
} else {
oo::class create ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 {
    superclass ::KeyAdapter
}
}

oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 {
    method initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7
            next
            my jset jouter $jouter
        }
        

        method keyPressed {evt} {
            [my jget jouter] columnsJTextFieldKeyPressed $evt
        }
        

        method keyTyped {evt} {
            [my jget jouter] columnsJTextFieldKeyTyped $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7} ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7

namespace eval ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 {
}

if {[info object isa class ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8]} {
    oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 superclass ::JObject
} else {
oo::class create ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 {
    superclass ::JObject
}
}

oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 {
    method initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] rowsJTextFieldActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8} ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 {::ActionListener}

namespace eval ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 {
}

if {[info object isa class ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9]} {
    oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 superclass ::JObject
} else {
oo::class create ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 {
    superclass ::JObject
}
}

oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 {
    method initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] cellWidthJTextFieldActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9} ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 {::ActionListener}

namespace eval ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 {
}

if {[info object isa class ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10]} {
    oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 superclass ::JObject
} else {
oo::class create ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 {
    superclass ::JObject
}
}

oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 {
    method initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] cellHeightJTextFieldActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10} ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 {::ActionListener}

namespace eval ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 {
}

if {[info object isa class ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11]} {
    oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 superclass ::JObject
} else {
oo::class create ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 {
    superclass ::JObject
}
}

oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 {
    method initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] jButton2ActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11} ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 {::ActionListener}

namespace eval ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 {
}

if {[info object isa class ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12]} {
    oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 superclass ::JObject
} else {
oo::class create ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 {
    superclass ::JObject
}
}

oo::define ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 {
    method initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] jButtonOrderActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12} ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 {::ActionListener}

namespace eval ::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 {
}


