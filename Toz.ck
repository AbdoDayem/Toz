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
@import "objects/Character.ck"
// ------------------------------------------------------------------- //
// Window Setup
Gravity.use2D(true);
Gravity.setGravity(@(0, -30));
GG.camera().orthographic();
GG.camera().viewSize(10.5);
GG.scene().backgroundColor(@(0.95, 0.95, 0.95));
//GWindow.fullscreen();
//GWindow.windowed(2880, 1800);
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
// Laptop Level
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
// Lindsey Scene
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
// My Sequencer Level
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
// Womp Womp Level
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
// Normal Distribution Level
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
        block(@(-7, -4), @(4, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(-4, -3), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(-2, -2), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(0, -3), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(2, -2), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(4, -3), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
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
        block(@(-7, -4), @(4, 0.1), @(0.2, 0.2, 0.2), true);

        movePortal(@(6.5, -3.5));

        block(@(-3, -3), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(-0.5, -2), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(2, -1), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(4.5, 0), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(7, 1), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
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
        block(@(-7, -4), @(4, 0.1), @(0.2, 0.2, 0.2), true);

        movePortal(@(-1.5, 2));

        block(@(-2, -3), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(0.5, -2), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(3, -1),  @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(5.5, 0), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(3, 1),   @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(0.5, 1), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
    }

}
// ------------------------------------------------------------------- //
// Marko Scene
class Scene12 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant13.1.wav", 1);
        spork_say("Comparison is the thief of joy twin", 7, @(0, 0, 0), @(-7, 4));

        FlatMaterial mat;
        TextureLoadDesc loadDesc;
        true => loadDesc.flip_y;
        Texture.load("images/ruff.png", loadDesc) @=> Texture tex;
        mat.colorMap(tex);
        mat.transparent(true);
        mat.alpha(0.9);
        GMesh plane(new PlaneGeometry,  mat);
        plane.sca(@(18, 11, 1));
        plane.posZ(-0.9);
        plane.posY(0);
        plane --> this;

        // Base Floor: Copy This
        player.pos(-7, 3);

        block(@(-7, 2),   @(4, 0.1),   @(0.2, 0.2, 0.2), true);
        block(@(-3.5, 1), @(2, 2), @(1,1,1), true, "images/video.png") @=> SoundGravityBlock block1;
        block(@(-1, 0),   @(2, 2), @(0.2, 0.2, 0.2), true, "images/notepad.png") @=> SoundGravityBlock block2;
        block(@(1.5, -1), @(1, 1), @(0.2, 0.2, 0.2), true, "images/musicPlayer.png") @=> SoundGravityBlock block3;
        block(@(4, -2),   @(1, 1), @(0.2, 0.2, 0.2), true, "images/folder.png") @=> SoundGravityBlock block4;

        @(0.5, 0.5, 1) => block1.size;
        @(0.5, 0.5, 1) => block2.size;
        @(0.5, 0.5, 1) => block3.size;
        @(0.5, 0.5, 1) => block4.size;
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
        block(@(-7, -4), @(4, 0.1), @(0.2, 0.2, 0.2), true);

        block(@(-4.5, -3), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(-3, -2),   @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(-1.5, -1), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(0, 0),     @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(1.5, -1),  @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(3, -2),    @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(4.5, -3),  @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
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
        block(@(-7, -4), @(8, 0.1), @(0.2, 0.2, 0.2), true);

        movePortal(@(6.8, 2));

        block(@(0, -3),   @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(2.5, -2), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(0, -1),   @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(2.5, 0),  @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(5, 1),    @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
    }

}
// ------------------------------------------------------------------- //
// Boss (?) Fight (?)
// I COOKED WITH THIS ONE HOLYYY
class Scene15 extends Scene
{
    GCircle eyeWhite;
    GCircle eyeOutline;
    GPlane line;
    GPlane pylon;

    0 => int frozen;
    @(0, 0) => vec2 eyePos;
    @(6.5, 0.8) => vec2 PYLON_POS;

    0.0 => float lookX;
    0.0 => float lookY;

    fun void setLine(vec2 a, vec2 b)
    {
        b.x - a.x => float dx;
        b.y - a.y => float dy;
        Math.sqrt(dx*dx + dy*dy) => float len;
        line.pos(@((a.x + b.x) / 2, (a.y + b.y) / 2, -0.3));
        line.sca(@(len, 0.1, 1));
        line.rotZ(Math.atan2(dy, dx));
    }

    // idk how to do rotated collisions, so 10000 boxes it is
    fun void freezeLine(vec2 a, vec2 b)
    {
        1 => frozen;
        setLine(a, b);

        b.x - a.x => float dx;
        b.y - a.y => float dy;
        Math.sqrt(dx*dx + dy*dy) => float dist;

        10 * dist => float numSteps;

        for (0 => int i; i < numSteps; i++)
        {
            i / numSteps => float t;
            block(@(a.x + dx * t, a.y + dy * t), @(0.05, 0.05), @(0.8, 0.1, 0.1), true);
        }
    }

    fun void enter()
    {
        super.enter();
        spork_narrate("audio/Rant17.wav", 1);

        // This is jsut here so i dont have to deal with null reference
        spork_say("", 5, @(0, 0, 0), @(-7, 4));

        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));
        block(@(3.0, -3.0), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(5.5, -2.0), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(3.5, -1.0), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(6.5,  0.0), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        @(0, 2.5) => eyePos;
        movePortal(eyePos);

        // Turn portal outline into an iris
        portal_outline.sca(@(2.4, 2.4, 1));
        portal_outline.color(@(0.2, 0.5, 0.7));

        eyeOutline.sca(@(5.4, 3.2, 1));
        eyeOutline.color(@(0.1, 0.1, 0.1));
        eyeOutline.pos(@(eyePos.x, eyePos.y, -0.8));
        eyeWhite.sca(@(5.0, 2.8, 1));
        eyeWhite.color(@(1, 1, 1));
        eyeWhite.pos(@(eyePos.x, eyePos.y, -0.75));
        eyeOutline --> this;
        eyeWhite --> this;

        // Pylon to connect line to
        pylon.sca(@(0.4, 1.5, 1));
        pylon.color(@(0.5, 0, 0.5));
        pylon.pos(@(PYLON_POS.x, PYLON_POS.y, 0));
        line.color(@(0.9, 0.1, 0.1));
        line --> this;
        pylon --> this;

        0 => frozen;
    }

    fun void update()
    {
        super.update();
        player.posX() - eyePos.x => float dx;
        player.posY() - eyePos.y => float dy;
        Math.sqrt(dx*dx + dy*dy) => float dist;

        // get direction of player movement
        0.0 => float dirx;
        0.0 => float diry;
        if (dist > 0.001) 
        {
            dx / dist => dirx; 
            dy / dist => diry;
        }
        // stare at player
        lookX + (dirx - lookX) * 0.1 => lookX;
        lookY + (diry - lookY) * 0.1 => lookY;
        @(eyePos.x + lookX * 0.5, eyePos.y + lookY * 0.15) => vec2 irisPos;
        @(eyePos.x + lookX * 0.7, eyePos.y + lookY * 0.2) => vec2 pupilPos;
        portal_outline.pos(@(irisPos.x, irisPos.y, -0.6));
        portal.pos(@(pupilPos.x, pupilPos.y, -0.5));

        // Draw line
        @(player.posX(), player.posY() - 0.25) => vec2 playerCenter;
        if (!frozen)
        {
            setLine(pupilPos, playerCenter);
            Math.fabs(player.posX() - PYLON_POS.x) < 0.25 => int nearX;
            Math.fabs(player.posY() - PYLON_POS.y) < 0.25 => int nearY;
            if (nearX && nearY) freezeLine(pupilPos, playerCenter);
        }
    }
}
// ------------------------------------------------------------------- //
// Sebastian Scene
// Im just recording a video of sebastians project for this one
// Aint nobody got time to to copy over 70000000 assets
class Scene16 extends Scene
{

    // Background
    Video overlay_vid("images/seb.mpeg");
    overlay_vid.loop(true);
    overlay_vid.gain(0);

    FlatMaterial overlay_mat;
    overlay_mat.colorMap(overlay_vid.texture());
    overlay_mat.transparent(true);
    overlay_mat.alpha(1);

    TextureLoadDesc loadDesc;
    true => loadDesc.flip_y;
    GMesh plane(new PlaneGeometry,  overlay_mat);
    plane.sca(@(17,-11,1));
    plane.posZ(-0.9);
    plane.posY(0);
    plane --> this;
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant18.wav", 1);
        spork_say("Get a load of this guy", 6, @(1, 1, 1), @(-7, 4));


        // Base Floor: Copy This
        block(@(-7, -4), @(4, 0.1), @(0.2, 0.2, 0.2), true);

        movePortal(@(7, 1));

        block(@(-4.5, -3), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(-2.5, -2), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(1, -1),    @(4, 0.1),   @(0.2, 0.2, 0.2), true);
        block(@(4.8, 0),   @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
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
        block(@(-7, -4), @(4, 0.1), @(0.2, 0.2, 0.2), true);

        movePortal(@(6.5, 0));

        block(@(-4, -3),  @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(-2.5, -2), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(-1, -1),  @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(3.5, -1), @(6, 0.1),   @(0.2, 0.2, 0.2), true);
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
        block(@(-7, -4), @(300, 0.1), @(0.2, 0.2, 0.2), true);

        block(@(0, -3), @(2, 0.1), @(0.2, 0.2, 0.2), true);
    }

}
// ------------------------------------------------------------------- //
// Nick Scene

// 99% of this is copy-pasted from Nick's visualizer
// I just changed sound sources and added gravity interaction

//-------------------------------------
//settings
//-------------------------------------

1024 => int WINDOW_SIZE;

// various waveform y-positions
-2.5 => float WAVEFORM_Y;
-2.52 => float WAVEFORM_Y2;
-2.54 => float WAVEFORM_Y3;
-2.56 => float WAVEFORM_Y4;

// narrower waveform for shape, changed from being based on display
2 => float WAVEFORM_WIDTH;

// controls flame height and responsiveness
2 => float WAVEFORM_MAX_HEIGHT;
5.0 => float WAVEFORM_SENSITIVITY;

// waterfall now represents smoke moving vertically
-2.5 => float SMOKE_BOTTOM;
4 => float SMOKE_TOP;

// width and vertical size of each spectrum
1 => float SPECTRUM_WIDTH;
-.65 => float SPECTRUM_BOTTOM;
.5 => float SPECTRUM_TOP;

// curves frequency-bin spacing
2.0 => float SPECTRUM_FOCUS;

// increased from original 64 for denser smoke
128 => int WATERFALL_DEPTH;

//-------------------------------------
//waterfall
//-------------------------------------

// each history position contains two mirrored GLines.
class Waterfall extends GGen
{
    // waterfall playhead
    0 => int playhead;

    GLines leftWfl[WATERFALL_DEPTH];
    GLines rightWfl[WATERFALL_DEPTH];

    // color grey
    @(.6, .6, .6) => vec3 color;

    // initialize mirrored halves
    for( int i; i < WATERFALL_DEPTH; i++ )
    {
        leftWfl[i] --> this;
        leftWfl[i].width(.01);
        leftWfl[i].color( color );

        rightWfl[i] --> this;
        rightWfl[i].width(.01);
        rightWfl[i].color( color );
    }

    // mirrored smoke left and right arrays.
    fun void latest( vec2 left[], vec2 right[] )
    {
        left => leftWfl[playhead].positions;
        right => rightWfl[playhead].positions;

        // advance playhead
        playhead++;
        // wrap it
        WATERFALL_DEPTH %=> playhead;
    }

    fun void update( float dt )
    {
        // position
        playhead => int pos;

        for( int i; i < WATERFALL_DEPTH; i++ )
        {
            pos--; if( pos < 0 ) WATERFALL_DEPTH-1 => pos;

            Math.remap(
                i, 0, WATERFALL_DEPTH-1,
                SMOKE_BOTTOM, SMOKE_TOP //smoke scale
            ) => float y;

            leftWfl[pos].posY( y );
            rightWfl[pos].posY( y );

            // set fade for both
            leftWfl[pos].color(
                color * Math.pow(1.0 - (i$float / WATERFALL_DEPTH), 4));
            rightWfl[pos].color(color * Math.pow(1.0 - (i$float / WATERFALL_DEPTH), 4));
        }
    }
}
class Scene19 extends Scene
{
    // Im just gonna chuck all of nicks objects in here
    // So i can remove them later
    GGen pit;
    pit.posY(-1.4);

    Shred @ audioShred;

    //-------------------------------------
    //wood gen
    //-------------------------------------

    GCylinder wood --> pit;

    wood.color(@(0.45, 0.25, 0.10));

    wood.posX(0);
    wood.posY(-2.65);
    wood.posZ(0.6);

    wood.scaX(0.5);
    wood.scaY(2.5);
    wood.scaZ(0.5);
    wood.rot(@(0, 0, -58));

    GCylinder wood2 --> pit;

    wood2.color(@(0.45, 0.25, 0.10));

    wood2.posX(0);
    wood2.posY(-2.6);
    wood2.posZ(0.8);

    wood2.scaX(0.5);
    wood2.scaY(2.5);
    wood2.scaZ(0.5);
    wood2.rot(@(0, 0, 58));

    //-------------------------------------
    //stone gen
    //-------------------------------------

    fun void makeStones(float x, float y, float z)
    {
        GSphere stone --> pit;

        stone.color(Color.GRAY);

        stone.posX(x);
        stone.posY(y);
        stone.posZ(z);

        stone.scaX(0.5);
        stone.scaY(0.5);
        stone.scaZ(0.5);
    }

    //-------------------------------------
    //waveform render
    //-------------------------------------

    GLines waveform --> pit;

    // thickness and color
    waveform.width(.05);
    waveform.color(Color.RED);

    // waveform y position established above
    waveform.posY( WAVEFORM_Y );

    // Z position (move toward camera)
    waveform.posZ(.5);

    GLines waveform2 --> pit;

    waveform2.width(.05);
    waveform2.color(Color.ORANGE);

    waveform2.posY( WAVEFORM_Y2 );

    waveform2.posZ(.6);

    GLines waveform3 --> pit;

    waveform3.width(.05);
    waveform3.color(Color.YELLOW);

    waveform3.posY( WAVEFORM_Y3 );

    waveform3.posZ(.9);

    GLines waveform4 --> pit;

    waveform4.width(.03);
    waveform4.color(Color.ORANGE);

    waveform4.posY( WAVEFORM_Y4 );

    waveform4.posZ(1.0);

    //-------------------------------------
    //audio input
    //-------------------------------------

    // This is my adjustment to nicks code so it takes in input from game
    // And not from microphone.
    dac => Gain input;
    input => Flip accum => blackhole;
    input => PoleZero dcbloke => FFT fft => blackhole;
    .95 => dcbloke.blockZero;
    WINDOW_SIZE => accum.size;
    Windowing.hann(WINDOW_SIZE) => fft.window;
    WINDOW_SIZE*2 => fft.size;
    Windowing.hann(WINDOW_SIZE) @=> float window[];

    //-------------------------------------
    //graphics data
    //-------------------------------------

    // sample array
    float samples[0];
    // FFT response
    complex response[0];

    // separate array for waveform
    vec2 waveformPositions[WINDOW_SIZE];

    // mirrored FFT, two arrays
    vec2 leftSpectrumPositions[WINDOW_SIZE];
    vec2 rightSpectrumPositions[WINDOW_SIZE];

    Waterfall waterfall --> pit;
    waterfall.posZ(-0.2);

    //-------------------------------------
    //waveform shape
    //-------------------------------------

    fun void map2waveform( float in[], vec2 out[] )
    {
        if( in.size() != out.size() )
        {
            <<< "size mismatch in map2waveform()", "" >>>;
            return;
        }
        
        //mapping to xyz coordinate
        int i;

        for( auto s : in )
        {

            -WAVEFORM_WIDTH/2 + WAVEFORM_WIDTH/WINDOW_SIZE*i => out[i].x;

            //s*2 * window[i] => out[i].y;
            
            Math.fabs(s) => float amplitude; //folds negative samples upward for waveform

            i$float / (WINDOW_SIZE-1) => float normalizedPosition; //determine position across waveform from 0 to 1 

            Math.fabs(normalizedPosition - 0.5) * 2 => float distanceFromCenter;

            1.0 - distanceFromCenter => float centerWeight;

            amplitude * WAVEFORM_SENSITIVITY * centerWeight => float flameHeight; //scale microphone amplitude to apply flame shape

            Math.min(flameHeight, WAVEFORM_MAX_HEIGHT) => out[i].y; //prevent extreme input from producing tall flames
            i++;
        }
    }

    fun void map2spectrum(complex in[], vec2 left[], vec2 right[])
    {
        Math.min(in.size(), left.size()) $ int => int binsToDraw;

        for( int i; i < binsToDraw; i++ )
        {
            // normalize FFT bin position from 0 to 1
            i$float / (binsToDraw-1) => float normalizedFrequency;

            // curve frequency spacing
            Math.pow(normalizedFrequency, SPECTRUM_FOCUS) => float curvedFrequency;

            // map frequency vertically in Y.
            Math.remap(curvedFrequency, 0, 1, SPECTRUM_BOTTOM, SPECTRUM_TOP) => float frequencyY;
            (in[i]$polar).mag => float magnitude;
            // preserve the sqrt magnitude compression from sndpeek, but use it to control WIDTH instead of HEIGHT.
            Math.sqrt(magnitude * 25) * SPECTRUM_WIDTH => float width;

            // mirror the same FFT magnitude around X = 0
            -width => left[i].x;
             width => right[i].x;

            // both sides have the same frequency
            frequencyY => left[i].y;
            frequencyY => right[i].y;
        }
        // Mirrored smoke sends two.
        waterfall.latest( left, right );
    }

    // do audio stuff
    fun void doAudio()
    {
        while( true )
        {
            // waveform
            accum.upchuck();
            accum.output( samples );

            // FFT
            fft.upchuck();
            fft.spectrum( response );

            // original: WINDOW_SIZE::samp/2.
            // /4 updates the analysis more frequently.
            WINDOW_SIZE::samp/4 => now;
        }
    }

    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant22.wav", 1);
        spork_say("Delusions of grandeur are not healthy twin", 8, @(1, 1, 1), @(-7, 4));

        // changing background color to black to match Nick's visualizer
        GG.scene().backgroundColor(@(0, 0, 0));
        overlay_material.alpha(0); // no need for the video in this one

        movePortal(@(3, 2));
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));

        pit --> this;
        spork ~ makeStones(1.2, -2.57, 1.0);
        spork ~ makeStones(-1.2, -2.57, 1.0);
        spork ~ makeStones(1.0, -2.58, 1.1);
        spork ~ makeStones(-1.0, -2.58, 1.1);
        spork ~ makeStones(0.8, -2.58, 1.2);
        spork ~ makeStones(-0.8, -2.58, 1.2);
        spork ~ makeStones(0.6, -2.59, 1.3);
        spork ~ makeStones(-0.6, -2.59, 1.3);
        spork ~ makeStones(0.4, -2.59, 1.4);
        spork ~ makeStones(-0.4, -2.59, 1.4);
        spork ~ makeStones(0.2, -2.6, 1.5);
        spork ~ makeStones(-0.2, -2.6, 1.5);
        spork ~ makeStones(0, -2.6, 1.5);
        spork ~ doAudio() @=> audioShred;
    }

    fun void update()
    {
        super.update();

        if( samples.size() == waveformPositions.size() )
        {
            // waveform samples to fire shape
            map2waveform( samples, waveformPositions );

            // send positions to GLines
            waveform.positions( waveformPositions );
            waveform2.positions( waveformPositions);
            waveform3.positions( waveformPositions);
            waveform4.positions( waveformPositions);
        }

        if( response.size() > 0 )
        {
            // FFT to mirrored smoke shape
            map2spectrum(
                response,
                leftSpectrumPositions,
                rightSpectrumPositions
            );

            // original update() changed Z positions, now moves smoke upward in Y.
            waterfall.update( GG.dt() );
        }

        // Gravity for the smoke floating
        if (Math.fabs(player.posX()) < SPECTRUM_WIDTH && player.posY() < pit.posY() + SMOKE_TOP)
            Gravity.setGravity(@(0, 12));
        else
            Gravity.setGravity(@(0, -30));
    }

    fun void exit()
    {
        // reset stuff i messed up to make it look like Nicks visualizer
        audioShred.exit();
        dac =< input;
        Gravity.setGravity(@(0, -30));
        super.exit();
        GG.scene().backgroundColor(@(0.95, 0.95, 0.95));
    }
}
// ------------------------------------------------------------------- //
// Milestone 1 Recovery Level
class Scene20 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant23.wav", 1);
        spork_say("I care about language decay :(", 8, @(0, 0, 0), @(-7, 4));

        overlay_material.alpha(0);

        movePortal(@(4, 0.35));

        // Base Floor
        block(@(0, -4), @(300, 0.1), @(0.2, 0.2, 0.2));

        // Man
        block(@(0, -3.45), @(0.5, 1), @(0, 0, 0), true, "", "audio/ma1.wav");

        // Tree
        block(@(2, -2.95), @(0.4, 2), @(0.55, 0.5, 0.45), true);
        block(@(2, -1.45), @(1.6, 1.6), @(0.65, 0.7, 0.6), true, "", "audio/mo1.wav");

        // Steps from the man up to the leaves
        block(@(0.7, -2.05), @(1, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(-0.4, -1.35), @(1, 0.1), @(0.2, 0.2, 0.2), true);
    }

}
// ------------------------------------------------------------------- //
// Not sponsored by Chodash
class Scene21 extends Scene
{
    fun void enter() 
    { 
        super.enter();
        spork_narrate("audio/Rant25.wav", 1);
        spork_say("Wait. Is this play about us", 6, @(0, 0, 0), @(-7, 4));

        // Base Floor: Copy This
        block(@(-7, -4), @(4, 0.1), @(0.2, 0.2, 0.2), true);

        movePortal(@(0.8, 1));

        block(@(-4.5, -3), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(-3, -2),   @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(-1.5, -1), @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(3, -1),    @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(4.5, -2),  @(1.5, 0.1), @(0.2, 0.2, 0.2), true);
        block(@(6, -3),    @(1.5, 0.1), @(0.2, 0.2, 0.2), true);

        block(@(0.8, -3), @(1, 1), @(0.2, 0.2, 0.2), true, "images/chodash.png", "audio/brenden.wav") @=> SoundGravityBlock block1;

    }

}
// ------------------------------------------------------------------- //
// Scene Setup
23 => int NUM_SCENES;

// This is dumb i know, i should've set up my code differently from the start
// but its the easiest way i could think of to reduce lag
// Without this its too laggy to even record a milestone video
fun SceneInterface makeScene(int i)
{
    // if(i == 10)  { TitleScene s("To Be Continued"); return s; } // Milestone 2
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
    if(i == 22)  { TitleScene s("Goodbye"); return s; }
    return null;
}
// ------------------------------------------------------------------- //
// Old Main Loop
// 0 => int counter;

// makeScene(counter) @=> SceneInterface @ current;
// current.enter();

// while(true)
// {
//     GG.nextFrame() => now;
//     Tween.update();
//     Keyboard.update();
//     Mouse.update();
//     Gravity.update();
//     current.update();

//     if(current.finished)
//     {
//         current.exit();
//         counter++;
//         if(counter == NUM_SCENES) me.exit();
//         makeScene(counter) @=> current;
//         current.enter();
//     }
// }

// New Main Loop
fun void runScene(int i)
{
    makeScene(i) @=> SceneInterface s;
    s.enter();

    while(true)
    {
        GG.nextFrame() => now;
        Tween.update();
        Keyboard.update();
        Mouse.update();
        Gravity.update();
        s.update();

        if(s.finished) break;
    }

    s.exit();
    null @=> s;
}

for(0 => int i; i < NUM_SCENES; i++)
{
    spork ~ runScene(i) @=> Shred @ sceneShred;

    while(!sceneShred.done()) GG.nextFrame() => now;
}

me.exit();


