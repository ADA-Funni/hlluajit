package;

class Run {
    static function main() {
        Sys.args().pop();

        #if hlsetup
        hl.setup.HLSetup.setHaxelib('hlluajit', () -> {
        #end
            if (Sys.args()[0] == 'setup-hl')
                Sys.command('build-hxcpp.cmd');
            else 
                Sys.println("Run \"haxelib run hlluajit setup-hl\" to set up the library!");
        #if hlsetup
        });
        #end
    }
}