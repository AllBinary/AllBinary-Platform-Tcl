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
# package org.allbinary.data.tree.dom

if {[info object isa class ::DirectoryDataModel]} {
    oo::define ::DirectoryDataModel superclass ::JObject
} else {
oo::class create ::DirectoryDataModel {
    superclass ::JObject
}
}

oo::define ::DirectoryDataModel {
    method initDefaults_DirectoryDataModel {} {
        my variable fileBasicArrayList transformDocumentInterface NO_TYPE
        set fileBasicArrayList {}
        set transformDocumentInterface {}
        set NO_TYPE 0
    }
    method initFields_DirectoryDataModel {} {
        
        
        my jset NO_TYPE 0
        return
    }
    
    constructor {file} {
        my initDefaults_DirectoryDataModel
        next
        my initFields_DirectoryDataModel
        my jset fileBasicArrayList [[::Directory::getInstance] search $file]
        my jset transformDocumentInterface [::TransformDocumentFactory::getInstance]
    }
    

    method getTypeId {} {
        return [my jget NO_TYPE]
    }
    

    method getTransformInfoInterface {} {
        return {}
    }
    

    method setTransformDocumentInterface {transformDocumentInterface} {
        my jset transformDocumentInterface $transformDocumentInterface
    }
    

    method getTransformDocumentInterface {} {
        return [my jget transformDocumentInterface]
    }
    

    method toXmlNode {document} {
        my variable fileBasicArrayList
        set dirNode [$document createElement "dir"]
        set size [$fileBasicArrayList size]
        set nextFile {}
        set fileNode {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextFile [$fileBasicArrayList get $index]
            set fileNode [[::FileDomDataModel new $nextFile] toXmlNode $document]
            $dirNode appendChild $fileNode
        }
        return $dirNode
    }
    

    method toXmlDoc {} {
        return [[my getTransformDocumentInterface] getDoc]
    }
    

    method view {} {
        set node [my toXmlNode [[my getTransformDocumentInterface] getDoc]]
        [[my getTransformDocumentInterface] getBaseNode] appendChild $node
        return [::XmlDocumentHelper::toString1 [[my getTransformDocumentInterface] getDoc]]
    }
}
jregisterclass {org.allbinary.data.tree.dom.DirectoryDataModel} ::DirectoryDataModel {::DomNodeInterface ::TransformInterface}

namespace eval ::DirectoryDataModel {
}


