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
# package org.allbinary.logic.io.file

if {[info object isa class ::FileFactory]} {
    oo::define ::FileFactory superclass ::JObject
} else {
oo::class create ::FileFactory {
    superclass ::JObject
}
}

oo::define ::FileFactory {
    method initDefaults_FileFactory {} {
        my variable context
        set context {}
    }
    method initFields_FileFactory {} {
        
        return
    }
    
    constructor {context} {
        my initDefaults_FileFactory
        next
        my jset context $context
    }
    
    

    method isFile {path} {
        try {
            [my jget context] openFileInput $path
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return false
        }
    }
    

    method getContext {} {
        return [my jget context]
    }
    

    method getFile {filePath} {
        return [::AbFile::createAbFileFromRawPath $filePath]
    }
    

    method getInstance {file childFilePath} {
        return [::AbFile::createAbFileWithChild $file $childFilePath]
    }
}
jregisterclass {org.allbinary.logic.io.file.FileFactory} ::FileFactory

namespace eval ::FileFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::FileFactory new [[::ResourceUtil::getInstance] getContext]]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::FileFactory::staticGet_SINGLETON]
    }
}


