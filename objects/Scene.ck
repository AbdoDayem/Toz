public class Scene extends SceneInterface
{
    // Flag to signal end of scene
    // int finished; 
    // Transition Key was pressed
    int pressed;
    // Start Position
    @(-6, -3) => vec2 START_POS;
    // Animate Shred
    Shred @ animateShred;
    Shred @ pulseShred;
    Shred @ sayShred;
    Shred @ narrateShred;

    // Create the player
    GGen player;
    player.sca(1);
    PlayerBody body(player);
    TextureLoadDesc tex_load_desc;

    // Animation Stuff (Ripped off from example)
    true => tex_load_desc.flip_y;
    false => tex_load_desc.gen_mips;
    SpriteAnimation player_idle(Texture.load("images/player-idle.png", tex_load_desc), 1, false);
    SpriteAnimation player_run(Texture.load("images/player-run.png", tex_load_desc), 14, true);
    SpriteAnimation player_jump(Texture.load("images/player-jump.png", tex_load_desc), 6, false);

    FlatMaterial sprite_material;
    TextureSampler sprite_sampler;
    TextureSampler.Filter_Linear => sprite_sampler.filterMin;
    TextureSampler.Filter_Linear => sprite_sampler.filterMag;
    TextureSampler.Filter_Linear => sprite_sampler.filterMip;
    sprite_material.sampler(sprite_sampler);
    sprite_material.colorMap(player_idle.sprite_sheet);
    sprite_material.transparent(true);

    PlaneGeometry plane_geo;
    GMesh sprite(plane_geo, sprite_material) --> player;

    player_idle @=> SpriteAnimation player_state; 
    0.0 => float lastX;

    // Background
    Video overlay_video("images/doodle.mpeg");
    overlay_video.loop(true);
    overlay_video.gain(0);

    FlatMaterial overlay_material;
    overlay_material.colorMap(overlay_video.texture());
    overlay_material.transparent(true);
    overlay_material.alpha(0.25);

    GMesh overlay(new PlaneGeometry, overlay_material);
    overlay.sca(@(10, 10, 1));
    overlay.pos(@(0, 1.5, -1));

    // Portal (I found a portal sprite but didnt like it so going back to gcircles)
    //Texture @ portal_tex;

    // same load desc as player, i really just need the flip y
    //Texture.load("images/portal.png", tex_load_desc) @=> portal_tex;
    //FlatMaterial portal_material;
    //portal_material.colorMap(portal_tex);
    //portal_material.transparent(true);
    
    // I lowkey dont know the difference between gmesh and gplane
    // but cat example uses gmesh so i guess ill larp
    //GMesh portal(new PlaneGeometry, portal_material) --> this;

    GCircle portal;
    GCircle portal_outline;
    portal_outline.sca(@(1.3, 1.9, 1));
    portal_outline.color(@(0.1, 0.1, 0.12));
    portal_outline.pos(@(6, -3, -0.6));
    @(0.1, 0.1, 0.2) => vec3 PORTAL_COLOR;
    portal.color(PORTAL_COLOR);
    @(1.2, 1.8, 1) => vec3 PORTAL_SCA;
    portal.sca(PORTAL_SCA);
    portal.pos(@(6, -3, -0.5));

    // Block always under portal
    block(@(portal.pos().x, portal.pos().y - 1), @(1.5, 0.1), @(0.2, 0.2, 0.2), true) @=> SoundGravityBlock portalBlock;
    

    // just in case
    fun void movePortal(vec2 pos)
    {
        portal.pos(pos.x, pos.y, -0.5);
        portal_outline.pos(pos.x, pos.y, -0.6);
        portalBlock.ggen.pos(pos.x, pos.y - 1);
    }

    // Create the Narrator
    // Make it sound crispy, like an old radio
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
    0.2  => gain.gain;

    // Click Clack
    SndBuf click;
    "audio/click.wav" => click.read;
    click.samples() => click.pos;
    Gain clickGain;
    0.2 => clickGain.gain;
    click => clickGain => dac;

    // Bind movement commands
    GravityRunCommand runCommand(body, 3);
    GravityJumpCommand jumpCommand(body, 10);

    // I feel like this isnt the way Brenden forsaw for doing this
    class DownCommand extends KeyboardCommand 
    {
        PlayerBody @ target;
        fun @construct(PlayerBody target){ target @=> this.target;}
        fun void run() 
        {
            if (target.landed) target.ggen.translate(@(0, -0.1, 0));
        }
    }
    DownCommand downCommand(body);

    fun void enter() 
    {   
        // moved these here, i think it helps with lag
        portal --> this;
        portal_outline --> this;
        cover --> this;
        player --> this;
        overlay --> this;

        Keyboard.bindAxis(runCommand, GWindow.KEY_W, GWindow.KEY_S, GWindow.KEY_A, GWindow.KEY_D);
        Keyboard.bind(jumpCommand, GWindow.KEY_W);
        Keyboard.bind(downCommand, GWindow.KEY_S);

        this --> GG.scene();
        0 => finished; 
        Tween.fade(cover, 0, 2::second);
        player.pos(START_POS);
        Gravity.add(body);
        0 => pressed;
        player.posX() => lastX;
        player_idle @=> player_state;
        -1 => sprite.scaX;
        spork ~ animate(.01) @=> animateShred;
        portal.sca(PORTAL_SCA);
        Gravity.add(portalBlock);
        spork ~ pulse() @=> pulseShred;
    }

    fun void exit() 
    {
        animateShred.exit();
        pulseShred.exit();
        sayShred.exit();
        narrateShred.exit();

        Tween.fade(cover, 1, 1.5::second);
        // So next scene fade in doesnt start till fade out ends
        now + 1.5::second => time end;
        while (now < end) 
        {
            GG.nextFrame() => now;
            Tween.update();
        }
        this --< GG.scene();
        this.detachChildren();
        Gravity.clear();
    }

    // This is basically tick() from minecraft
    fun void update()
    {
        Math.fabs(player.posX() - portal.posX()) < 0.6 => int overX;
        Math.fabs(player.posY() - portal.posY()) < 1.0 => int overY;
        (overX && overY) => int inside;

        if (inside) portal.color(@(PORTAL_COLOR.x, PORTAL_COLOR.y, PORTAL_COLOR.z + 0.2));
        else portal.color(PORTAL_COLOR);

        if (inside && GWindow.keyDown(GWindow.KEY_SPACE)) 1 => pressed;
        if (!inside) 0 => pressed; 
        if (pressed && GWindow.keyUp(GWindow.KEY_SPACE)) 1 => finished;

        if (player.posY() < -10) player.pos(START_POS);
        if (player.posX() < -8) player.posX(-8);
        if (player.posX() > 8) player.posX(8);

        animatePlayer();
    }

    // Copied From Chodash Examples
    // sorry this is a mess, i just kept adding stuff
    fun SoundGravityBlock block(vec2 pos, vec2 size, vec3 color, int oneWay, string image, string sound) 
    {
        GPlane cube --> this;
        if (image != "")
        {
            FlatMaterial mat;
            TextureLoadDesc loadDesc;
            true => loadDesc.flip_y;
            Texture.load(image, loadDesc) @=> Texture tex;
            mat.colorMap(tex);
            cube.material(mat);
        } else
        {
            cube.color(color);
        }

        SoundGravityBlock solid(cube, size);

        if (sound != "")
        {
            solid.setSound(sound);
        } 

        cube.pos(@(pos.x, pos.y, 0));
        cube.sca(@(size.x, size.y, 1));
        if (oneWay) solid.oneWay(true);
        Gravity.add(solid);

        return solid;
    }

    // no image, no sound, yes oneway
    fun SoundGravityBlock block(vec2 pos, vec2 size, vec3 color, int oneWay) 
    {
        return block(pos, size, color, oneWay, ""); 
    }

    // no image, yes sound, yes oneway 
    // (if you have oneway, and you put 1 string, its image)
    // (if no one way, and you put 1 string, its sound)
    fun SoundGravityBlock block(vec2 pos, vec2 size, vec3 color, int oneWay, string image) 
    {
        return block(pos, size, color, oneWay, image, ""); 
    }

    // yes image, no sound, no oneway
    fun SoundGravityBlock block(vec2 pos, vec2 size, vec3 color, string sound) 
    {
        return block(pos, size, color, true, "", sound); 
    }

    // no image, no sound, no oneway
    fun SoundGravityBlock block(vec2 pos, vec2 size, vec3 color) 
    {
        return block(pos, size, color, true, "", ""); 
    }

    // so i can kill it
    fun void spork_narrate(string path, float sec)
    {
        spork ~ narrate(path, sec) @=> narrateShred;
    }

    // Play narration after sec Seconds
    fun void narrate(string path, float sec)
    {
        sec::second => now;
        SndBuf narrator;
        narrator => hpf;
        path => narrator.read;
        0 => narrator.pos;
        now + narrator.length() => time end;
        while(now < end) 100::ms => now;
        //narrator.length() => now;
    }

    // Makes the clicks different than the clacks
    // So i can play sounds mid tween
    class Blip extends Chommand
    {
        SndBuf @ snd;
        fun @construct(SndBuf s) 
        { 
            s @=> snd; 
        }
        fun void run()
        {
            Math.random2f(0.8, 1.2) => snd.rate;
            0 => snd.pos;
        }
    }

    // so i can kill it
    fun void spork_say(string str, float sec, vec3 color, vec2 pos)
    {
        spork ~ say(str, sec, color, pos) @=> sayShred;
    }

    // write out text
    fun void say(string str, float sec, vec3 color, vec2 pos)
    {
        sec::second => now;
        PolyFont speech;
        speech --> this;

        speech.text(str, 0);
        speech.color(color);
        speech.pos(pos);
        speech.sca(0.5);
                
        for (GText ch : speech.chars)
        {
            ch.color(color);
            ch.sca(0);
        }
        for (GText ch : speech.chars)
        {
            TweenScale reveal(ch, @(1, 1, 1), 1::ms, TweenEase.LINEAR);
            reveal.onDone(new Blip(click));

            ch.text().lower() => string letter;
            Tween.play(reveal);
            100::ms => now;
        }
    }

    // Ripped off from example
    fun void animate(float frame_duration_secs)
    {
        null @=> SpriteAnimation current_animation;
        0 => int current_frame;
        // accumulator to know when to flip animation frames
        0 => float time_since_last_frame;
        
        // render loop
        while (true)
        {
            // synchronize
            GG.nextFrame() => now;

            // animation transition
            if (player_state != current_animation) {
                player_state @=> current_animation;
                0 => current_frame;

                // recalculate the texture scale for a single frame
                @(
                    1.0 / current_animation.frames,
                    1.0
                ) => vec2 frame_uv_scale;
                sprite_material.scale(frame_uv_scale);

                // update the sprite sheet
                sprite_material.colorMap(current_animation.sprite_sheet);

                // switch to first frame of new animation
                sprite_material.offset(@(current_frame $ float / current_animation.frames, 0));
                0 => time_since_last_frame; // reset frame timer
            } 
            // play animation
            else if (time_since_last_frame >= frame_duration_secs) {
                // advance to next frame
                0 => time_since_last_frame;

                if (!current_animation.loop && current_frame + 1 >= current_animation.frames) {
                    // reached end of animation
                    continue;
                }
                (current_frame + 1) % current_animation.frames => current_frame;
                sprite_material.offset(@(current_frame $ float / current_animation.frames, 0));
            } else {
                GG.dt() +=> time_since_last_frame;
            }
        }
    }

    // Ripped off from example
    // Modified to make sense with chodash PlayerBody
    fun void animatePlayer()
    {
        player.posX() - lastX => float dx;
        player.posX() => lastX;

        // Lazy approach, just checks positions and does animation state based off that
        if (!body.landed)
        {
            if (player_state != player_jump) player_jump @=> player_state;
        }
        else if (Math.fabs(dx) > 0.001)
        {
            if (player_state != player_run) player_run @=> player_state;
        }
        else
        {
            if (player_state != player_idle) player_idle @=> player_state;
        }

        if (dx > 0.001) -1 => sprite.scaX;
        else if (dx < -0.001) 1 => sprite.scaX;
    }
    
    // Tween maxxing
    fun void pulse()
    {
        while (true)
        {
            TweenAnimation @ anim;
            new TweenAnimation @=> anim;

            TweenScale grow(portal, PORTAL_SCA * 1.03, 2::second, TweenEase.LINEAR);
            TweenScale shrink(portal, PORTAL_SCA, 2::second, TweenEase.LINEAR);

            anim.add(grow).add(shrink);
            Tween.play(anim);

            4::second => now;  
        }
    }
}