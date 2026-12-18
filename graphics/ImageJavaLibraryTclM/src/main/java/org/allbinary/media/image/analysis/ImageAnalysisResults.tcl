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
# package org.allbinary.media.image.analysis

if {[info object isa class ::ImageAnalysisResults]} {
    oo::define ::ImageAnalysisResults superclass ::JObject
} else {
oo::class create ::ImageAnalysisResults {
    superclass ::JObject
}
}

oo::define ::ImageAnalysisResults {
    method initDefaults_ImageAnalysisResults {} {
        my variable imageColorRangeResults imageColorResults averageAmbientLevel
        set imageColorRangeResults {}
        set imageColorResults {}
        set averageAmbientLevel 0.0
    }
    method initFields_ImageAnalysisResults {} {
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ImageAnalysisResults
        next
        my jset imageColorRangeResults [::ImageColorRangeResults new]
        my jset imageColorResults [::ImageColorResults new]
    }
    

    method getImageColorRangeResults {} {
        return [my jget imageColorRangeResults]
    }
    

    method setImageColorRangeResults {imageColorRangeResults} {
        my jset imageColorRangeResults $imageColorRangeResults
    }
    

    method getAverageAmbientLevel {} {
        return [my jget averageAmbientLevel]
    }
    

    method setAverageAmbientLevel {averageAmbientLevel} {
        my jset averageAmbientLevel $averageAmbientLevel
    }
    

    method getImageColorResults {} {
        return [my jget imageColorResults]
    }
    

    method setImageColorResults {imageColorResults} {
        my jset imageColorResults $imageColorResults
    }
}
jregisterclass {org.allbinary.media.image.analysis.ImageAnalysisResults} ::ImageAnalysisResults

namespace eval ::ImageAnalysisResults {
}


