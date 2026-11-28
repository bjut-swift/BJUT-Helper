N = 5;
C = 3*10^8;

d1=1022228206.42;  x1= 7766188.44;
y1 =-21960535.34;z1 = 12522838.56;
X1 =[x1 y1 z1]';
d2= 1024096139.11;  x2=-25922679.66;
y2 =-6629461.28;z2 = 31864.37;
X2 =[x2 y2 z2]';
d3 = 1021729070.63;  x3 =-5743774.02;
y3 =-25828319.92;z3 = 1692757.72;
X3 =[x3 y3 z3]';
d4 = 1021259581.09; x4 =-2786005.69;
y4 =-15900725.8;z4 = 21302003.49;
X4 =[x4 y4 z4]';

x=0;y= 0;z= 0;
X =[x y z]';
ctb = 0;delX= 0;  delctb = 0;
%%
K = 0.5;
for j = 1:N
    X = X + delX;
    ctb = ctb + delctb;
    r1 =((X - X1)' * (X - X1)) ^ .5;
    r2 =((X - X2)' * (X - X2)) ^ .5;
    r3 =((X - X3)' * (X - X3)) ^ .5;
    r4 =((X - X4)' * (X - X4)) ^ .5;
    error = -[r1 - (d1 + ctb); r2 - (d2 + ctb); r3 - (d3 + ctb); r4 - (d4 + ctb)];
    
    L(j)=(r1-(d1 + ctb)) ^ 2+(r2 -(d2 + ctb)) ^ 2 ...
+(r3-(d3+ctb)) ^ 2+(r4-(d4+ctb)) ^ 2;
    grad1=[- (1/ r1) * (X1 - X)' -1];
    grad2 =[- (1/ r2) * (X2 - X)' -1];
    grad3=[- (1/ r3) * (X3 - X)' -1];
    grad4=[- (1/ r4) * (X4 - X)' -1];
    Grad =[grad1; grad2; grad3; grad4];
    Gradinv =(inv(Grad' * Grad)) * Grad';
    
    delX = K * [1 0 0 0;0 1 0 0;0 0 1 0]  *Gradinv * error;
    delctb = K * [0 0 0 1]  * Gradinv * error;

    xx(j)=[1 0 0]* X;
    yy(j)=[0 1 0]* X;
    zz(j)=[0 0 1]* X;
end
figure
% L收敛就是定位收敛了
plot(L)
format long
X
tb = ctb / C

figure
plot(xx);
hold on;
plot(yy);
hold on;
plot(zz);
legend('x', 'y', 'z');
axis([1 10 -1.5*10^7 1*10^7])
