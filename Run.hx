package;

class Run {
    static function main() {
        Sys.args().pop();

        // For the hlsetup library
        if (Sys.args()[0] == 'setup-hl')
            Sys.command('build-hxcpp.cmd');
        else 
            Sys.println("Run \"haxelib run hlluajit setup-hl\" to set up the library!");
    }
}