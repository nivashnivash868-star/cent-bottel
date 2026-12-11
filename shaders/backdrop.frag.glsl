precision highp float;
      uniform float uTime, uFloor, uPulse, uSmoke; uniform vec2 uRes, uCenter, uMouse; uniform vec3 uAccent, uGlow;
      varying vec2 vUv;
      float hash(vec2 p){ return fract(sin(dot(p, vec2(127.1,311.7))) * 43758.5453); }
      float noise(vec2 p){ vec2 i=floor(p), f=fract(p); f=f*f*(3.0-2.0*f);
        return mix(mix(hash(i),hash(i+vec2(1,0)),f.x), mix(hash(i+vec2(0,1)),hash(i+vec2(1,1)),f.x), f.y); }
      float fbm(vec2 p){ float v=0.0, a=0.5; for(int i=0;i<5;i++){ v+=a*noise(p); p=p*2.03+vec2(1.7,9.2); a*=0.5; } return v; }
      void main(){
        float asp = uRes.x / uRes.y;
        vec2 p = (vUv - uCenter) * vec2(asp, 1.0);
        p += uMouse * 0.018;
        vec3 col = vec3(0.0314);

        float halo = exp(-dot(p*vec2(1.5,1.15), p*vec2(1.5,1.15)) * 4.2);
        col += uAccent * halo * (0.85 + uPulse*0.6);
        col += uGlow * exp(-dot(p,p)*22.0) * (0.16 + uPulse*0.3);

        // light shafts falling from above the bottle
        vec2 o = p - vec2(0.02, 0.78);
        float ang = atan(o.x, -o.y);
        float shaft = pow(noise(vec2(ang*11.0, uTime*0.09)), 3.0) + pow(noise(vec2(ang*27.0 + 5.0, -uTime*0.13)), 4.0)*0.6;
        shaft *= exp(-ang*ang*6.0) * smoothstep(1.35, 0.2, length(o));
        col += mix(uAccent, uGlow, 0.45) * shaft * 0.34;

        // drifting smoke
        vec2 q = p*2.1 + vec2(0.0, -uTime*0.035);
        float warp = fbm(q + fbm(q*1.6 + uTime*0.025));
        float smoke = smoothstep(0.38, 0.86, fbm(q + warp*1.9));
        col += mix(uAccent, uGlow, 0.3) * smoke * 0.34 * uSmoke * exp(-dot(p,p)*1.7);

        // light leaks at the frame edges
        vec2 e = vUv - vec2(-0.05, 0.9 + sin(uTime*0.11)*0.07);
        col += uAccent * exp(-dot(e,e)*9.0) * 0.4;
        vec2 f = vUv - vec2(1.07, 0.12 + cos(uTime*0.09)*0.08);
        col += uGlow * exp(-dot(f,f)*11.0) * 0.12;

        // floor pool and horizon
        vec2 g = (vUv - vec2(uCenter.x, uFloor)) * vec2(asp, 1.0);
        float pool = exp(-(g.x*g.x*9.0 + g.y*g.y*210.0));
        col += mix(uAccent, uGlow, 0.5) * pool * 0.55;
        col += uGlow * exp(-(g.x*g.x*2.2 + g.y*g.y*60000.0)) * 0.22;

        col *= 1.0 - smoothstep(0.45, 1.15, length((vUv-0.5)*vec2(1.15,1.0))) * 0.7;
        col += (hash(vUv*uRes + fract(uTime)) - 0.5) * 0.022;
        gl_FragColor = vec4(pow(max(col, 0.0), vec3(2.2)), 1.0);
        #include <colorspace_fragment>
      }
