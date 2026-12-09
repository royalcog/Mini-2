varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
    vec4 c = v_vColour * texture2D(gm_BaseTexture, v_vTexcoord);
    if (c.r + c.g + c.b < 0.004) discard;   // pure black = the map's empty sky: let the real sky show through
    gl_FragColor = c;
}