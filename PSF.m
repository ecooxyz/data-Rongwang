clc;
clear;
%%
setup = setup_maker;
f = setup.f;
Fl = setup.trans.fl;
c2 = setup.wave.c2;
c1 = setup.wave.c1;
z1 = setup.geom.z1 ;
z2 = setup.geom.z2;
x2 = setup.geom.x2;
y2 = setup.geom.y2;
w = 2*pi*f;
d1 = setup.matl.d1;
k2 = 2*pi*1000*f./c2;
a = setup.trans.d/2;
r_flaw = 1;
[A_Gauss,B_Gauss] = gauss_c15;
%%
[v,zr,setup] = MGbeam(setup);
% z2 = setup.geom.z2;
Dr = zr;
% plot(z2,abs(v));
%% PSF
for j = 1:15
b =B_Gauss(j) + 1i*zr./Fl; % modify coefficients for focused probe
C = 1+((1i*b)/Dr)*(z1+(z2*c2)/c1);
D = 1i*(b/Dr)*(c2/c1);
g_last = ((1i*k2+(b*(x2.^2+y2.^2)*D)./(a.^2*C.^2))-D./C);
end
g_middle  = v.^2.* g_last;
g = (1i*w*d1.*v)/(4*pi^2).* g_middle;
g = abs(g);
g1 = g/max(max(g));
figure(2);
plot(x2,g1);
grid on;
set(gca, 'GridLineStyle', ':');  % ÉèÖÃÎªĞéÏß
set(gca, 'GridAlpha', 1);