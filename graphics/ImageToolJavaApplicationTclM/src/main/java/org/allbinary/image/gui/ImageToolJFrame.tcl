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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JFrame}

if {[info object isa class ::ImageToolJFrame]} {
    oo::define ::ImageToolJFrame superclass ::JFrame
} else {
oo::class create ::ImageToolJFrame {
    superclass ::JFrame
}
}

oo::define ::ImageToolJFrame {
    method initDefaults_ImageToolJFrame {} {
        my variable logUtil commonStrings fileJDialog imageProcessorInput analysisActionJDialog analyzeJMenuItem blueJLabel colorRangeJLabel createStripImageJMenuItem fileJMenu generateSpriteSplitterMenuItem generateRotationMenuItem generateMirrorSpriteMenuItem generateRotationSpriteJMenuItem greenJLabel jPanel1 mainJMenuBar maxBlueJTextField maxGreenJTextField maxJLabel maxRedJTextField minBlueJTextField minGreenJTextField minJLabel minRedJTextField mirrorJMenuItem okJButton openImageJMenuItem processingJMenu redJLabel scaleImagesJMenuItem canvasImagesJMenuItem createIconImagesJMenuItem titleJLabel
        set logUtil {}
        set commonStrings {}
        set fileJDialog {}
        set imageProcessorInput {}
        set analysisActionJDialog {}
        set analyzeJMenuItem {}
        set blueJLabel {}
        set colorRangeJLabel {}
        set createStripImageJMenuItem {}
        set fileJMenu {}
        set generateSpriteSplitterMenuItem {}
        set generateRotationMenuItem {}
        set generateMirrorSpriteMenuItem {}
        set generateRotationSpriteJMenuItem {}
        set greenJLabel {}
        set jPanel1 {}
        set mainJMenuBar {}
        set maxBlueJTextField {}
        set maxGreenJTextField {}
        set maxJLabel {}
        set maxRedJTextField {}
        set minBlueJTextField {}
        set minGreenJTextField {}
        set minJLabel {}
        set minRedJTextField {}
        set mirrorJMenuItem {}
        set okJButton {}
        set openImageJMenuItem {}
        set processingJMenu {}
        set redJLabel {}
        set scaleImagesJMenuItem {}
        set canvasImagesJMenuItem {}
        set createIconImagesJMenuItem {}
        set titleJLabel {}
    }
    method initFields_ImageToolJFrame {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ImageToolJFrame
        next
        my initFields_ImageToolJFrame
        my initComponents
        set commonPhoneStrings [::CommonPhoneStrings::getInstance]
        my setSize 640 480
        [my getMaxRedJTextField] setText "255"
        [my getMaxGreenJTextField] setText "255"
        [my getMaxBlueJTextField] setText "255"
        [my getMinRedJTextField] setText [$commonPhoneStrings jget ZERO]
        [my getMinGreenJTextField] setText [$commonPhoneStrings jget ZERO]
        [my getMinBlueJTextField] setText [$commonPhoneStrings jget ZERO]
        my jset fileJDialog [::FileJDialog new]
        [my jget fileJDialog] addFinishedListener [self]
    }
    

    method initComponents {} {
        my variable analysisActionJDialog analyzeJMenuItem blueJLabel colorRangeJLabel createStripImageJMenuItem fileJMenu generateSpriteSplitterMenuItem generateRotationMenuItem generateMirrorSpriteMenuItem generateRotationSpriteJMenuItem greenJLabel jPanel1 mainJMenuBar maxBlueJTextField maxGreenJTextField maxJLabel maxRedJTextField minBlueJTextField minGreenJTextField minJLabel minRedJTextField mirrorJMenuItem okJButton openImageJMenuItem processingJMenu redJLabel scaleImagesJMenuItem canvasImagesJMenuItem createIconImagesJMenuItem titleJLabel
        my jset analysisActionJDialog [::JDialog new]
        my jset titleJLabel [::JLabel new]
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
        my jset jPanel1 [::JPanel new]
        my jset mainJMenuBar [::JMenuBar new]
        my jset fileJMenu [::JMenu new]
        my jset openImageJMenuItem [::JMenuItem new]
        my jset processingJMenu [::JMenu new]
        my jset analyzeJMenuItem [::JMenuItem new]
        my jset generateSpriteSplitterMenuItem [::JMenuItem new]
        my jset generateRotationMenuItem [::JMenuItem new]
        my jset generateMirrorSpriteMenuItem [::JMenuItem new]
        my jset generateRotationSpriteJMenuItem [::JMenuItem new]
        my jset createStripImageJMenuItem [::JMenuItem new]
        my jset mirrorJMenuItem [::JMenuItem new]
        my jset scaleImagesJMenuItem [::JMenuItem new]
        my jset canvasImagesJMenuItem [::JMenuItem new]
        my jset createIconImagesJMenuItem [::JMenuItem new]
        $analysisActionJDialog setMinimumSize [::Dimension new 350 250]
        $titleJLabel setText "              Color At Action Options            "
        $colorRangeJLabel setText "Color Range"
        $redJLabel setText "Red:"
        $minJLabel setText "Minimum"
        $maxJLabel setText "Maximum"
        $greenJLabel setText "Green:"
        $blueJLabel setText "Blue:"
        $okJButton setText "OK"
        $okJButton addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 new [self]]
        set analysisActionJDialogLayout [::GroupLayout new [$analysisActionJDialog getContentPane]]
        [$analysisActionJDialog getContentPane] setLayout $analysisActionJDialogLayout
        $analysisActionJDialogLayout setHorizontalGroup [[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[$analysisActionJDialogLayout createSequentialGroup] addContainerGap] add [[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[[[[[$analysisActionJDialogLayout createSequentialGroup] add [[[[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_LEADING]] add $blueJLabel] add $greenJLabel] add $redJLabel] add $colorRangeJLabel]] add 29 29 29] add [[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [::GroupLayout::staticGet_TRAILING] $minJLabel [::GroupLayout::staticGet_DEFAULT_SIZE] 58 [::Short::staticGet_MAX_VALUE]] add [[[[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_TRAILING] false] add [::GroupLayout::staticGet_LEADING] $minBlueJTextField] add [::GroupLayout::staticGet_LEADING] $minGreenJTextField] add [::GroupLayout::staticGet_LEADING] $minRedJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 42 [::Short::staticGet_MAX_VALUE]] add [::GroupLayout::staticGet_LEADING] $okJButton]]] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add [[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_TRAILING]] add [::GroupLayout::staticGet_LEADING] [[[$analysisActionJDialogLayout createSequentialGroup] add [[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_TRAILING] false] add [::GroupLayout::staticGet_LEADING] $maxRedJTextField] add [::GroupLayout::staticGet_LEADING] [[[$analysisActionJDialogLayout createSequentialGroup] add 1 1 1] add [[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_LEADING]] add $maxBlueJTextField] add $maxGreenJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 43 [::GroupLayout::staticGet_PREFERRED_SIZE]]]]] addPreferredGap [::LayoutStyle::staticGet_RELATED] 17 [::Short::staticGet_MAX_VALUE]]] add [::GroupLayout::staticGet_LEADING] $maxJLabel [::GroupLayout::staticGet_DEFAULT_SIZE] 61 [::Short::staticGet_MAX_VALUE]]] addContainerGap]] add [::GroupLayout::staticGet_TRAILING] [[[$analysisActionJDialogLayout createSequentialGroup] add $titleJLabel] add 25 25 25]]]]
        $analysisActionJDialogLayout setVerticalGroup [[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[[[[[[[[[[[$analysisActionJDialogLayout createSequentialGroup] add $titleJLabel] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add [[[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_BASELINE]] add $minJLabel] add $colorRangeJLabel] add $maxJLabel]] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add [[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_TRAILING]] add $redJLabel] add [[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_BASELINE]] add $minRedJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] add $maxRedJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]]] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add [[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_TRAILING]] add $greenJLabel] add [[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_BASELINE]] add $minGreenJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] add $maxGreenJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]]] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add [[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_TRAILING]] add $blueJLabel] add [[[$analysisActionJDialogLayout createParallelGroup [::GroupLayout::staticGet_BASELINE]] add $minBlueJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] add $maxBlueJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]]] add 16 16 16] add $okJButton] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
        my setDefaultCloseOperation [::WindowConstants::staticGet_EXIT_ON_CLOSE]
        [my getContentPane] setLayout [::GridLayout new 1 0]
        $jPanel1 setLayout [::GridLayout new 1 0]
        [my getContentPane] add $jPanel1
        $fileJMenu setText "File"
        $fileJMenu addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 new [self]]
        $openImageJMenuItem setText "Open"
        $openImageJMenuItem addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 new [self]]
        $fileJMenu add $openImageJMenuItem
        $mainJMenuBar add $fileJMenu
        $processingJMenu setText "Processing"
        $processingJMenu addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 new [self]]
        $analyzeJMenuItem setText "Image Analyze"
        $analyzeJMenuItem addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 new [self]]
        $processingJMenu add $analyzeJMenuItem
        $generateMirrorSpriteMenuItem setText "Mirror Sprite Generator"
        $generateMirrorSpriteMenuItem addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 new [self]]
        $processingJMenu add $generateMirrorSpriteMenuItem
        $generateRotationSpriteJMenuItem setText "Rotation Sprite Generator"
        $generateRotationSpriteJMenuItem addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 new [self]]
        $processingJMenu add $generateRotationSpriteJMenuItem
        $generateSpriteSplitterMenuItem setText "Sprite Splitter Generator"
        $generateSpriteSplitterMenuItem addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 new [self]]
        $processingJMenu add $generateSpriteSplitterMenuItem
        $generateRotationMenuItem setText "Rotate Image Generator"
        $generateRotationMenuItem addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 new [self]]
        $processingJMenu add $generateRotationMenuItem
        $createStripImageJMenuItem setText "Multi Image Unifier"
        $createStripImageJMenuItem addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 new [self]]
        $processingJMenu add $createStripImageJMenuItem
        $mirrorJMenuItem setText "Mirror Image(s)"
        $mirrorJMenuItem addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 new [self]]
        $processingJMenu add $mirrorJMenuItem
        $scaleImagesJMenuItem setText "Scale Image(s)"
        $scaleImagesJMenuItem addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 new [self]]
        $processingJMenu add $scaleImagesJMenuItem
        $canvasImagesJMenuItem setText "Canvas Image(s)"
        $canvasImagesJMenuItem addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 new [self]]
        $processingJMenu add $canvasImagesJMenuItem
        $createIconImagesJMenuItem setText "Create Icon Image(s)"
        $createIconImagesJMenuItem addActionListener [::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 new [self]]
        $processingJMenu add $createIconImagesJMenuItem
        $mainJMenuBar add $processingJMenu
        my setJMenuBar $mainJMenuBar
        my pack
    }
    

    method createStripImageJMenuItemActionPerformed {evt} {
        my variable jPanel1
        try {
            set imageUnifierJPanel [::ImageUnifierJPanel new [my jget imageProcessorInput]]
            $jPanel1 removeAll
            $jPanel1 add $imageUnifierJPanel
            $jPanel1 updateUI
            ::ImageToolJFrame::staticSet_imageProcessorInputCompositeInterface $imageUnifierJPanel
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "createStripImageJMenuItemActionPerformed" $e
        }
    }
    

    method okJButtonActionPerformed {evt} {
        my variable logUtil jPanel1
        try {
            $logUtil putF "Starting" [self] "okJButtonActionPerformed"
            set imageAnalysisResultsArray [[::ImageAnalysis::getInstance] process [[my jget imageProcessorInput] getBufferedImageArray] [my getColorRangeInterface]]
            $jPanel1 removeAll
            $jPanel1 add [::ImageAnalysisResultsJPanel new $imageAnalysisResultsArray]
            $jPanel1 updateUI
            [my jget analysisActionJDialog] setVisible false
            ::ImageToolJFrame::staticSet_imageProcessorInputCompositeInterface {}
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "okJButtonActionPerformed" $e
        }
    }
    

    method processingJMenuActionPerformed {evt} {
    }
    

    method openImageJMenuItemActionPerformed {evt} {
        my variable logUtil
        try {
            $logUtil putF "Starting" [self] "openImageJMenuItemActionPerformed"
            [my jget fileJDialog] setVisible true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "openImageJMenuItemActionPerformed" $e
        }
    }
    

    method onFiles {files} {
        my variable logUtil imageProcessorInput
        try {
            $logUtil putF [string cat [string cat "Reading " [jstr [$files length]]] " files."] [self] "onFiles"
            ::Arrays::sort $files [::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 new]
            set bufferedImageArray [jarray [$files length] {} {ClassOrInterfaceType}]
            for {set index 0} {[expr {$index < [$files length]}]} {jpostincr index 1} {
                $bufferedImageArray set $index [::ImageIO::read [$files get $index]]
                if {[expr {[$bufferedImageArray get $index] eq {}}]} {
                    ::error [jexception Exception [string cat "Unable to read file: " [jstr [[$files get $index] getPath]]]]
                }
            }
            my jset imageProcessorInput [::ImageProcessorInput new $files $bufferedImageArray]
            [my jget fileJDialog] setVisible false
            if {[expr {[::ImageToolJFrame::staticGet_imageProcessorInputCompositeInterface] ne {}}]} {
                [::ImageToolJFrame::staticGet_imageProcessorInputCompositeInterface] setImageProcessorInput $imageProcessorInput
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "onFiles" $e
        }
    }
    

    method fileJMenuActionPerformed {evt} {
    }
    

    method analyzeJMenuItemActionPerformed {evt} {
        my variable logUtil
        try {
            $logUtil putF "Starting" [self] "analyzeJMenuItemActionPerformed"
            [my jget analysisActionJDialog] setVisible true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "analyzeJMenuItemActionPerformed" $e
        }
    }
    

    method generateRotationSpriteJMenuItemActionPerformed {evt} {
        my variable logUtil jPanel1
        try {
            $logUtil putF "Starting" [self] "generateRotationSpriteJMenuItemActionPerformed"
            set spriteImageJPanel [::RotationSpriteImageJPanel new [my jget imageProcessorInput]]
            $jPanel1 removeAll
            $jPanel1 add $spriteImageJPanel
            $jPanel1 updateUI
            ::ImageToolJFrame::staticSet_imageProcessorInputCompositeInterface $spriteImageJPanel
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "generateRotationSpriteJMenuItemActionPerformed" $e
        }
    }
    

    method generateSpriteSplitterMenuItemActionPerformed {evt} {
        my variable logUtil jPanel1
        try {
            $logUtil putF "Starting" [self] "generateRotationSpriteJMenuItemActionPerformed"
            set imageJPanel [::SpriteSplitterImageJPanel new [my jget imageProcessorInput]]
            $jPanel1 removeAll
            $jPanel1 add $imageJPanel
            $jPanel1 updateUI
            ::ImageToolJFrame::staticSet_imageProcessorInputCompositeInterface $imageJPanel
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "generateRotationMenuItemActionPerformed" $e
        }
    }
    

    method generateRotationMenuItemActionPerformed {evt} {
        my variable logUtil jPanel1
        try {
            $logUtil putF "Starting" [self] "generateRotationSpriteJMenuItemActionPerformed"
            set rotationImageJPanel [::RotationImageJPanel new [my jget imageProcessorInput]]
            $jPanel1 removeAll
            $jPanel1 add $rotationImageJPanel
            $jPanel1 updateUI
            ::ImageToolJFrame::staticSet_imageProcessorInputCompositeInterface $rotationImageJPanel
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "generateRotationMenuItemActionPerformed" $e
        }
    }
    

    method scaleImagesJMenuItemActionPerformed {evt} {
        my variable logUtil commonStrings jPanel1
        try {
            $logUtil putF [$commonStrings jget START] [self] "scaleImagesJMenuItemActionPerformed"
            set resizeImageJPanel [::ResizeImageJPanel new [my jget imageProcessorInput]]
            $jPanel1 removeAll
            $jPanel1 add $resizeImageJPanel
            $jPanel1 updateUI
            ::ImageToolJFrame::staticSet_imageProcessorInputCompositeInterface $resizeImageJPanel
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "scaleImagesJMenuItemActionPerformed" $e
        }
    }
    

    method createIconsJMenuItemActionPerformed {evt} {
        my variable logUtil commonStrings jPanel1
        try {
            $logUtil putF [$commonStrings jget START] [self] "createIconsJMenuItemActionPerformed"
            set createIconImagesJPanel [::CreateIconImagesJPanel new [my jget imageProcessorInput]]
            $jPanel1 removeAll
            $jPanel1 add $createIconImagesJPanel
            $jPanel1 updateUI
            ::ImageToolJFrame::staticSet_imageProcessorInputCompositeInterface $createIconImagesJPanel
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "scaleImagesJMenuItemActionPerformed" $e
        }
    }
    

    method canvasImagesJMenuItemActionPerformed {evt} {
        my variable logUtil commonStrings jPanel1
        try {
            $logUtil putF [$commonStrings jget START] [self] "canvasImagesJMenuItemActionPerformed"
            set resizeImageJPanel [::CanvasImageJPanel new [my jget imageProcessorInput]]
            $jPanel1 removeAll
            $jPanel1 add $resizeImageJPanel
            $jPanel1 updateUI
            ::ImageToolJFrame::staticSet_imageProcessorInputCompositeInterface $resizeImageJPanel
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "scaleImagesJMenuItemActionPerformed" $e
        }
    }
    

    method generateMirrorSpriteMenuItemActionPerformed {evt} {
        my variable logUtil jPanel1
        try {
            $logUtil putF "Starting" [self] "generateMirrorSpriteJMenuItemActionPerformed"
            set spriteImageJPanel [::MirrorSpriteImageJPanel new [my jget imageProcessorInput]]
            $jPanel1 removeAll
            $jPanel1 add $spriteImageJPanel
            $jPanel1 updateUI
            ::ImageToolJFrame::staticSet_imageProcessorInputCompositeInterface $spriteImageJPanel
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "generateMirrorSpriteJMenuItemActionPerformed" $e
        }
    }
    

    method mirrorJMenuItemActionPerformed {evt} {
        my variable logUtil jPanel1
        try {
            $logUtil putF "Starting" [self] "generateMirrorJMenuItemActionPerformed"
            set mirrorImageJPanel [::MirrorImageJPanel new [my jget imageProcessorInput]]
            $jPanel1 removeAll
            $jPanel1 add $mirrorImageJPanel
            $jPanel1 updateUI
            ::ImageToolJFrame::staticSet_imageProcessorInputCompositeInterface $mirrorImageJPanel
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "generateMirrorJMenuItemActionPerformed" $e
        }
    }
    

    method getColorRangeInterface {} {
        set colorRangeInterface [::ColorRange new]
        $colorRangeInterface setMinRed [junbox [[my getMinRedJTextField] getText] intValue]
        $colorRangeInterface setMaxRed [junbox [[my getMaxRedJTextField] getText] intValue]
        $colorRangeInterface setMinGreen [junbox [[my getMinGreenJTextField] getText] intValue]
        $colorRangeInterface setMaxGreen [junbox [[my getMaxGreenJTextField] getText] intValue]
        $colorRangeInterface setMinBlue [junbox [[my getMinBlueJTextField] getText] intValue]
        $colorRangeInterface setMaxBlue [junbox [[my getMaxBlueJTextField] getText] intValue]
        return $colorRangeInterface
    }
    

    method getMaxBlueJTextField {} {
        return [my jget maxBlueJTextField]
    }
    

    method setMaxBlueJTextField {maxBlueJTextField} {
        my jset maxBlueJTextField [my jget maxBlueJTextField]
    }
    

    method getMaxGreenJTextField {} {
        return [my jget maxGreenJTextField]
    }
    

    method setMaxGreenJTextField {maxGreenJTextField} {
        my jset maxGreenJTextField [my jget maxGreenJTextField]
    }
    

    method getMaxRedJTextField {} {
        return [my jget maxRedJTextField]
    }
    

    method setMaxRedJTextField {maxRedJTextField} {
        my jset maxRedJTextField [my jget maxRedJTextField]
    }
    

    method getMinBlueJTextField {} {
        return [my jget minBlueJTextField]
    }
    

    method setMinBlueJTextField {minBlueJTextField} {
        my jset minBlueJTextField [my jget minBlueJTextField]
    }
    

    method getMinGreenJTextField {} {
        return [my jget minGreenJTextField]
    }
    

    method setMinGreenJTextField {minGreenJTextField} {
        my jset minGreenJTextField [my jget minGreenJTextField]
    }
    

    method getMinRedJTextField {} {
        return [my jget minRedJTextField]
    }
    

    method setMinRedJTextField {minRedJTextField} {
        my jset minRedJTextField [my jget minRedJTextField]
    }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame} ::ImageToolJFrame {::FileJDialogListenerInterface}

namespace eval ::ImageToolJFrame {
    variable imageProcessorInputCompositeInterfaceValue {}
    variable imageProcessorInputCompositeInterfaceSet 0
    proc staticGet_imageProcessorInputCompositeInterface {} {
        variable imageProcessorInputCompositeInterfaceValue
        variable imageProcessorInputCompositeInterfaceSet
        if {!$imageProcessorInputCompositeInterfaceSet} {
            set imageProcessorInputCompositeInterfaceSet 1
            set imageProcessorInputCompositeInterfaceValue {}
        }
        return $imageProcessorInputCompositeInterfaceValue
    }
    proc staticSet_imageProcessorInputCompositeInterface {value} {
        variable imageProcessorInputCompositeInterfaceValue
        variable imageProcessorInputCompositeInterfaceSet
        set imageProcessorInputCompositeInterfaceSet 1
        set imageProcessorInputCompositeInterfaceValue $value
    }
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] okJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] fileJMenuActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] openImageJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] processingJMenuActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] analyzeJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] generateMirrorSpriteMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] generateRotationSpriteJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] generateSpriteSplitterMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] generateRotationMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] createStripImageJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] mirrorJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] scaleImagesJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] canvasImagesJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] createIconsJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14} ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 {::ActionListener}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 {
}

if {[info object isa class ::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1]} {
    oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 superclass ::JObject
} else {
oo::class create ::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 {
    superclass ::JObject
}
}

oo::define ::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 {
    method initDefaults_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 {} {
    }
    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 {} {
        return
    }
        
    constructor {} {
        next
        }
        

        method compare {file1 file2} {
            set fileNameIndexValue1 [my extractIndexNumberIfAnyFromFileName [$file1 getName]]
            set fileNameIndexValue2 [my extractIndexNumberIfAnyFromFileName [$file2 getName]]
            return [jint [expr {$fileNameIndexValue1 - $fileNameIndexValue2}]]
        }
        

        method extractIndexNumberIfAnyFromFileName {name} {
            set i 0
            try {
                set start [jint [expr {[jstringfind $name [jchar [scan "_" %c]] last] + 1}]]
                set end [jstringfind $name [jchar [scan "." %c]] last]
                set number [jsubstring $name $start $end]
                set i [string trim $number]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                set i 0
            }
            return $i
        }
}
jregisterclass {org.allbinary.image.gui.ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1} ::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 {::Comparator}

namespace eval ::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 {
}


