// Toz
// By: Abdullah Abdeldayem
// ------------------------------------------------------------------- //
@import "chodash"
@import "objects/SceneInterface"
@import "objects/PolyFont.ck"
@import "objects/SoundGravityBlock.ck"
@import "objects/PlayerBody.ck"
@import "objects/SpriteAnimation.ck"
@import "objects/Scene.ck"
@import "objects/TitleScene.ck"
// ------------------------------------------------------------------- //
// Window Setup
Gravity.use2D(true);
Gravity.setGravity(@(0, -30));
GG.camera().orthographic();
GG.camera().viewSize(10.5);
GG.scene().backgroundColor(@(0.95, 0.95, 0.95));
GWindow.fullscreen();
GG.scene().light() @=> GLight light;
1 => light.intensity;
GG.camera().pos(@(0, 0, 30));
GG.camera().lookAt(@(0, 0, 0));
GText.defaultFont(me.dir() + "./fonts/e.ttf");
// ------------------------------------------------------------------- //
// Background Noise because I think its cool ig
HPF hpf;  
LPF lpf;  
Gain crisp;  
Dyno limiter;  
Gain gain;
hpf => lpf => crisp => limiter => gain => dac;

400  => hpf.freq;
3000 => lpf.freq;
2.0  => hpf.Q;
2.0  => lpf.Q;
4.0  => crisp.gain;
limiter.limit();
0.005 => gain.gain;
Noise noise => hpf;
// ------------------------------------------------------------------- //
class Scene1 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant1.wav", 1);
        spork_say("Maybe start with ''Hello'' next time!", 5, @(0, 0, 0), @(-7, 4));

        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
        // block(@(0, -3), @(300, 0.1), @(0.2, 0.2, 0.2), true);
        // block(@(0, -2), @(0.5, 0.5), @(0.2, 0.2, 0.2), true, "images/player-idle.png");
    }
}
// ------------------------------------------------------------------- //
class Scene2 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant2.wav", 1);
        spork_say("Completely normal activities", 9, @(0, 0, 0), @(-7, 4));


        // Base Floor: Copy This
        block(@(-7, -4), @(4, 0.1), @(0.2, 0.2, 0.2), false);

        block(@(-3, -4), @(1.5, 0.1), @(0.2, 0.2, 0.2), false);
        block(@(0, -4), @(1.5, 0.1), @(0.2, 0.2, 0.2), false);
        block(@(3, -4), @(1.5, 0.1), @(0.2, 0.2, 0.2), false);
    }

}
// ------------------------------------------------------------------- //
class Scene3 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant3.wav", 1);
        spork_say("RIP Laptop", 7, @(0, 0, 0), @(-7, 4));


        // Base Floor: Copy This
        block(@(-7, -4), @(4, 0.1), @(0.2, 0.2, 0.2), false);

        block(@(-3, -4), @(1.5, 1), @(0.2, 0.2, 0.2), true, "images/laptop.png");
        block(@(0, -3.5), @(1.5, 1), @(0.2, 0.2, 0.2), true, "images/laptop.png");
        block(@(3, -4), @(1.5, 1), @(0.2, 0.2, 0.2), true, "images/laptop.png");
    }
}
// ------------------------------------------------------------------- //
class Scene4 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant4.wav", 1);
        spork_say("Cope", 7, @(0, 0, 0), @(-7, 4));

        movePortal(@(6, 1));

        // Base Floor: Copy This
        block(@(-7, -4), @(4, 0.1), @(0.2, 0.2, 0.2), false);

        block(@(-3, -3), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(0, -2), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(3, -1), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
    }

}
// ------------------------------------------------------------------- //
class Scene5 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant6.1.wav", 1);
        spork_say("Comparison is the thief of joy twin", 6, @(0, 0, 0), @(-7, 4));

        movePortal(@(-7, 2));

        // Base Floor: Copy This
        block(@(-7, -4), @(4, 0.1), @(0.2, 0.2, 0.2), false);

        block(@(-3, -4), @(1.5, 1.5), @(0.2, 0.2, 0.2), true, "images/face1_transparent.png") @=> SoundGravityBlock block1;
        block(@(0, -4), @(1.5, 1.5), @(0.2, 0.2, 0.2), true, "images/face2_transparent.png") @=> SoundGravityBlock block2;
        block(@(3, -4), @(1.5, 1.5), @(0.2, 0.2, 0.2), true, "images/face3_transparent.png") @=> SoundGravityBlock block3;
        block(@(6, -4), @(1.5, 1.5), @(0.2, 0.2, 0.2), true, "images/face3_transparent.png") @=> SoundGravityBlock block4;
        block(@(4.5, -3), @(1.5, 1.5), @(0.2, 0.2, 0.2), true, "images/face2_transparent.png") @=> SoundGravityBlock block5;
        block(@(1.5, -3), @(1.5, 1.5), @(0.2, 0.2, 0.2), true, "images/face1_transparent.png") @=> SoundGravityBlock block6;
        block(@(-1.5, -3), @(1.5, 1.5), @(0.2, 0.2, 0.2), true, "images/face1_transparent.png") @=> SoundGravityBlock block7;
        block(@(0, -2), @(1.5, 1.5), @(0.2, 0.2, 0.2), true, "images/face2_transparent.png") @=> SoundGravityBlock block8;
        block(@(3, -2), @(1.5, 1.5), @(0.2, 0.2, 0.2), true, "images/face3_transparent.png") @=> SoundGravityBlock block9;
        block(@(1.5, -1), @(1.5, 1.5), @(0.2, 0.2, 0.2), true, "images/face2_transparent.png") @=> SoundGravityBlock block10;
        block(@(-1.5, 0), @(1.5, 1.5), @(0.2, 0.2, 0.2), true, "images/face1_transparent.png") @=> SoundGravityBlock block11;
        block(@(-4, 1), @(1.5, 1.5), @(0.2, 0.2, 0.2), true, "images/face3_transparent.png") @=> SoundGravityBlock block12;

        block1.ggen.rotateZ(Math.random2(0, 16) * Math.PI/8);
        block2.ggen.rotateZ(Math.random2(0, 16) * Math.PI/8);
        block3.ggen.rotateZ(Math.random2(0, 16) * Math.PI/8);
        block4.ggen.rotateZ(Math.random2(0, 16) * Math.PI/8);
        block5.ggen.rotateZ(Math.random2(0, 16) * Math.PI/8);
        block6.ggen.rotateZ(Math.random2(0, 16) * Math.PI/8);
        block7.ggen.rotateZ(Math.random2(0, 16) * Math.PI/8);
        block8.ggen.rotateZ(Math.random2(0, 16) * Math.PI/8);
        block9.ggen.rotateZ(Math.random2(0, 16) * Math.PI/8);
        block10.ggen.rotateZ(Math.random2(0, 16) * Math.PI/8);
        block11.ggen.rotateZ(Math.random2(0, 16) * Math.PI/8);
        block12.ggen.rotateZ(Math.random2(0, 16) * Math.PI/8);

        @(0.8, 0.8, 1) => block1.size;
        @(0.8, 0.8, 1) => block2.size;
        @(0.8, 0.8, 1) => block3.size;
        @(0.8, 0.8, 1) => block4.size;
        @(0.8, 0.8, 1) => block5.size;
        @(0.8, 0.8, 1) => block6.size;
        @(0.8, 0.8, 1) => block7.size;
        @(0.8, 0.8, 1) => block8.size;
        @(0.8, 0.8, 1) => block9.size;
        @(0.8, 0.8, 1) => block10.size;
        @(0.8, 0.8, 1) => block11.size;
        @(0.8, 0.8, 1) => block12.size;
    }

}
// ------------------------------------------------------------------- //
class Scene6 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant7.wav", 1);
        spork_say("Yea, we've seen the sequencer bro", 3, @(0, 0, 0), @(-7, 4));

        movePortal(@(6, 1));

        // Base Floor: Copy This
        block(@(-7, -4), @(4, 0.1), @(0.2, 0.2, 0.2), false);

        block(@(-4, -3), @(0.5, 0.45), @(0.2, 0.2, 0.2), true, "images/snare.png", "audio/snare.wav");
        block(@(-2, -2), @(0.5, 0.45), @(0.2, 0.2, 0.2), true, "images/cymbal.png", "audio/cymbal.wav");
        block(@(0, -1), @(1, 1), @(0.2, 0.2, 0.2), true, "images/guitar.png", "audio/guitar.wav");
        block(@(2, 0), @(1, 0.8), @(0.2, 0.2, 0.2), true, "images/drums.png", "audio/drums.wav");
        block(@(4, 1), @(1, 1), @(0.2, 0.2, 0.2), true, "images/trumpet.png", "audio/trumpet.wav");
    }

}
// ------------------------------------------------------------------- //
class Scene7 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant8.wav", 1);
        spork_say("Womp Womp", 4, @(0, 0, 0), @(-7, 4));
        player.pos(-7, 3);

        movePortal(@(6, -3));

        // Base Floor: Copy This
        block(@(-7, 2), @(4, 0.1), @(0.2, 0.2, 0.2), false);

        block(@(3, -2.5), @(1.5, 0.4), @(0.2, 0.2, 0.2), true, "images/womp.png", "audio/womp4.wav");
        block(@(1, -1.5), @(1.5, 0.4), @(0.2, 0.2, 0.2), true, "images/womp.png", "audio/womp3.wav");
        block(@(-1, -0.5), @(1.5, 0.4), @(0.2, 0.2, 0.2), true, "images/womp.png", "audio/womp2.wav");
        block(@(-3, 0.5), @(1.5, 0.4), @(0.2, 0.2, 0.2), true, "images/womp.png", "audio/womp1.wav");
    }

}
// ------------------------------------------------------------------- //
class Scene8 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant9.wav", 1);
        spork_say("For being stupid, you sure are a nerd", 12.5, @(0, 0, 0), @(-7, 4));
        player.pos(-7, 3);

        movePortal(@(-2.22, 0.22));

        FlatMaterial mat;
        TextureLoadDesc loadDesc;
        true => loadDesc.flip_y;
        Texture.load("images/normal_dist_bg.png", loadDesc) @=> Texture tex;
        mat.colorMap(tex);
        mat.transparent(true);
        mat.alpha(0.9);
        GMesh plane(new PlaneGeometry,  mat);
        plane.sca(@(15, 7.5, 1));
        plane.posZ(-0.9);
        plane.posY(-1.9);
        plane --> this;

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));

        block(@(-0.33, 0.7), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(1.6, -0.8), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(2.5, -2.1), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(3.5, -3.2), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
    }

}
// ------------------------------------------------------------------- //
class Scene9 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant10.wav", 1);
        spork_say("(Spoiler Alert: He's not okay with that)", 5, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
class Scene10 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant11.1.wav", 1);
        spork_say("Well well well...", 5, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
class Scene11 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant12.wav", 1);
        spork_say("This rant is impressively long", 5, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
class Scene12 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant13.1.wav", 1);
        spork_say("Comparison is the thief of joy twin", 7, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
class Scene13 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant15.wav", 1);
        spork_say("Then do it bruh", 5, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
class Scene14 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant16.wav", 1);
        spork_say("Talk about big ego", 10, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
// Boss (?) Fight (?)
class Scene15 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant17.wav", 1);
        spork_say("", 5, @(0, 0, 0), @(-7, 4)); // so i dont have to deal with handling null shreds

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
class Scene16 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant18.wav", 1);
        spork_say("Get a load of this guy", 6, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
class Scene17 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant20.wav", 1);
        spork_say("Have you considered woodworking", 10, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
class Scene18 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant21.wav", 1);
        spork_say("Sorry Alex, I like my comfort zone", 4, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
class Scene19 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant22.wav", 1);
        spork_say("Delusions of grandeur are not healthy twin", 8, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
class Scene20 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant23.wav", 1);
        spork_say("I care about language decay :(", 8, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
class Scene21 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant25.wav", 1);
        spork_say("Wait. Is this play about us", 6, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
    }

}
// ------------------------------------------------------------------- //
// Scene Setup
22 => int NUM_SCENES;

// This is dumb i know, i should've set up my code differently from the start
// but its the easiest way i could think of to reduce lag
// Without this its too laggy to even record a milestone video
fun SceneInterface makeScene(int i)
{
    if(i == 10)  { TitleScene s("To Be Continued"); return s; } // Milestone 2
    if(i == 0)  { TitleScene s("Toz"); return s; }
    if(i == 1)  { Scene1 s;  return s; }
    if(i == 2)  { Scene2 s;  return s; }
    if(i == 3)  { Scene3 s;  return s; }
    if(i == 4)  { Scene4 s;  return s; }
    if(i == 5)  { Scene5 s;  return s; }
    if(i == 6)  { Scene6 s;  return s; }
    if(i == 7)  { Scene7 s;  return s; }
    if(i == 8)  { Scene8 s;  return s; }
    if(i == 9)  { Scene9 s;  return s; }
    if(i == 10) { Scene10 s; return s; }
    if(i == 11) { Scene11 s; return s; }
    if(i == 12) { Scene12 s; return s; }
    if(i == 13) { Scene13 s; return s; }
    if(i == 14) { Scene14 s; return s; }
    if(i == 15) { Scene15 s; return s; }
    if(i == 16) { Scene16 s; return s; }
    if(i == 17) { Scene17 s; return s; }
    if(i == 18) { Scene18 s; return s; }
    if(i == 19) { Scene19 s; return s; }
    if(i == 20) { Scene20 s; return s; }
    if(i == 21) { Scene21 s; return s; }
    return null;
}
// ------------------------------------------------------------------- //
// Main Loop
0 => int counter;

makeScene(counter) @=> SceneInterface @ current;
current.enter();

while(true)
{
    GG.nextFrame() => now;
    Tween.update();
    Keyboard.update();
    Mouse.update();
    Gravity.update();
    current.update();

    if(current.finished)
    {
        current.exit();
        counter++;
        if(counter == NUM_SCENES) me.exit();
        makeScene(counter) @=> current;
        current.enter();
    }
}


