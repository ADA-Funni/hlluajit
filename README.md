# LuaJIT for HashLink
> [!WARNING]
> This branch is vibecoded!
> 
> AI wrote the bindings and externs, but the tests, setup and documentation were me.
> 
> If you have reservations about high AI usage, please either **contribute to the `legacy` branch instead, or do not use this library**.
> 
> I wrote this warning because I figured I should be honest about the tools I used here, and I am definitely expecting to lose friends or fans over this.
> 
> I know that I am also a massive hypocrite for doing this, and I have criticised/insulted many people in the past for using AI, even in little ways.
> 
> My true standpoint on AI is that I don't care how much of it you use in your code, just so long as you understand your code and aren't just writing bullshit on a prompt, then I will accept your code as perfectly fine to use. Actually maintain your codebase and don't sit on your arse all day whilst AI does all the work for you. It's the same logic behind copypasting code from Stack Overflow; if you don't understand your code and are just taking random shit from a website without knowing what it does, then you deserve criticism for it because you haven't bothered to learn what it actually does.
> 
> Meanwhile, I actually understand how to create HashLink bindings already, as shown from my previous commits on this repository, but I don't want to copypaste every single function into there by hand; it's been putting me off on working on LuaJIT for HashLink for weeks, so I just had Freebuff do it in 5 minutes and continued with testing the externs myself straight away.
> 
> If it makes you feel any better, my art, animations, music, and everything else I code apart from native bindings and C++ related stuff is fully human-made. The reason I use AI for native bindings is because linker errors are a bitch to figure out (I literally have to ask a chatbot to solve them regardless) and because I'm not writing an entire goddamn codebase twice for the C++ bindings or for the Haxe file. Are you?
>
> TLDR: AI wrote the bindings and the Haxe extern, I wrote the tests, setup, documentation, and touched up the AI's code to remove some strange comments in it.
Run `build-hxcpp.cmd` to compile the HDLL, then run `haxe build.hxml` and `hl main.hl` to test the bindings.

## Credits
ADA_Funni - Programmed the library

Freebuff (AI) - Wrote down the externs for me.

Special thanks to MAJigsaw77 for providing the .lib files I used to bind LuaJIT to the .DLL!