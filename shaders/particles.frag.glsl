uniform vec3 uColor; uniform float uW, uOpacity, uShape; varying float vA;
      void main(){
        vec2 c = gl_PointCoord - 0.5; float d = length(c); float a;
        if (uShape > 1.5) a = smoothstep(0.045, 0.0, abs(c.x + c.y*0.18)) * smoothstep(0.5, 0.05, abs(c.y)); // rain
        else if (uShape > 0.5) a = smoothstep(0.5,0.42,d)*smoothstep(0.28,0.46,d) + smoothstep(0.1,0.0,length(c-vec2(-0.14,-0.16))); // bubble
        else a = pow(smoothstep(0.5, 0.0, d), 1.8);
        gl_FragColor = vec4(uColor, a * vA * uW * uOpacity);
        #include <colorspace_fragment>
      }
