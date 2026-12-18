# Generated Code Do Not Modify

if {[info object isa class ::AppTest]} {
    oo::define ::AppTest superclass ::JObject
} else {
oo::class create ::AppTest {
    superclass ::JObject
}
}

oo::define ::AppTest {
    method initDefaults_AppTest {} {
    }
    method initFields_AppTest {} {
        return
    }

    constructor {} {
        next
    }
    

    method testAddition {} {
        ::Assertions::assertEquals 2 [jint [expr {1 + 1}]]
    }
    

    method testStringEquality {} {
        set expected "Hello World!"
        set actual "Hello World!"
        ::Assertions::assertEquals $expected $actual
    }
    

    method testBooleanAssertions {} {
        ::Assertions::assertTrue true
        ::Assertions::assertFalse false
    }
}
jregisterclass {AppTest} ::AppTest

namespace eval ::AppTest {
}


