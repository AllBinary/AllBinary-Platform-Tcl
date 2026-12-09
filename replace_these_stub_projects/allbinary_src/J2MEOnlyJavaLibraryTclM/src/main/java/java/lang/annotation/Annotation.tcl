# Generated Code Do Not Modify
# package java.lang.annotation

if {[info object isa class ::Annotation]} {
    oo::define ::Annotation superclass ::JObject
} else {
oo::class create ::Annotation {
    superclass ::JObject
}
}

oo::define ::Annotation {
    method initDefaults_Annotation {} {
    }
    method initFields_Annotation {} {
        return
    }
    

    method annotationType {} {
        ::error [jexception AbstractMethodError annotationType]
    }
}
jregisterclass {java.lang.annotation.Annotation} ::Annotation

namespace eval ::Annotation {
}


