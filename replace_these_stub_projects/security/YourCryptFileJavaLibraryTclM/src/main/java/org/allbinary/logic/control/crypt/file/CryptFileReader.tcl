# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt.file

if {[info object isa class ::CryptFileReader]} {
    oo::define ::CryptFileReader superclass ::JObject
} else {
oo::class create ::CryptFileReader {
    superclass ::JObject
}
}

oo::define ::CryptFileReader {
    method initDefaults_CryptFileReader {} {
    }
    method initFields_CryptFileReader {} {
        return
    }
    
    constructor {decryptedExtension encryptedExtension} {
        next
    }
    

    method get {fileAbPath} {
        return {}
    }
    

    method getInputStream {fileAbPath} {
        return {}
    }
}
jregisterclass {org.allbinary.logic.control.crypt.file.CryptFileReader} ::CryptFileReader

namespace eval ::CryptFileReader {
}


