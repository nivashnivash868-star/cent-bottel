attribute vec3 aRand; uniform float uTime, uSize, uRise, uSway, uH, uSwirl; varying float vA;
      void main(){
        vec3 p = position;
        float y = mod(p.y + uH*0.5 + uTime*uRise*(0.5+aRand.x), uH) - uH*0.5;
        float life = (y + uH*0.5)/uH;
        p.y = y;
        p.x += sin(uTime*(0.2+aRand.y*0.5) + aRand.z*6.28) * uSway;
        if (uSwirl > 0.5) { // two ribbons of curling smoke
          float side = aRand.z > 0.5 ? 1.0 : -1.0;
          float a = life*7.0 - uTime*0.5 + side;
          p.x = side*1.25 + sin(a)*(0.12+life*0.5) + (aRand.x-0.5)*0.12;
          p.z = cos(a)*0.35 - 0.5 + (aRand.y-0.5)*0.12;
        }
        vA = smoothstep(0.0,0.18,life) * smoothstep(1.0,0.7,life) * (0.35 + 0.65*abs(sin(uTime*0.6 + aRand.y*6.28)));
        vec4 mv = modelViewMatrix * vec4(p,1.0);
        gl_PointSize = uSize * (0.4 + aRand.z) * (300.0 / -mv.z) ;
        gl_Position = projectionMatrix * mv;
      }
