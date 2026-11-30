// Ripped off from examples
public class SpriteAnimation 
{
    Texture sprite_sheet;
    int frames;
    int loop; // true if the animation should loop

    fun @construct(Texture@ tex, int frames, int loop) {
        tex @=> this.sprite_sheet;
        frames => this.frames;
        loop => this.loop;
    }
}