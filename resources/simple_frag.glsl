#version 330 core 

out vec4 color;

uniform vec3 MatAmb;
uniform vec3 MatDif;
uniform vec3 MatSpec;
uniform float MatShine;

//interpolated normal and light vector in camera space
in vec3 fragNor;
in vec3 lightDir;
//position of the vertex in camera space
in vec3 EPos;

void main()
{
    vec3 light = vec3(1.0);
    vec3 ambient = MatAmb;

	vec3 normal = normalize(fragNor);
	vec3 light = normalize(lightDir);
    float dC = max(dot(normal, light), 0.0);
    vec3 diffuse = MatDif * dC;

    vec3 viewDir = normalize(-EPos);
    vec3 halfAngle = normalize(lightDir + viewDir);
    float blinnTerm = dot(normal, halfAngle);
    blinnTerm = clamp(blinnTerm, 0, 1);
    blinnTerm = pow(blinnTerm, MatShine);

	color = vec4((diffuse + ambient + (MatSpec * blinnTerm)) * light, 1.0);
}
