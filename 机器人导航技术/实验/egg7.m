N  =  50;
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
delX= 0;  delctb = 0;   ctb = 0;
x  =  0;    y  =  0;     z  =  4000000;
X = [x y z]';
%%
for j = 1:N
    X = X + delX;
    ctb = ctb +delctb;
    r1  =  ((X  -  X1)'  *   (X  -  X1))^.5;
    r2  =  ((X  -  X2)'  *   (X  -  X2))^.5;
    r3  =  ((X  -  X3)'  *   (X  -  X3))^.5;
    r4  =  ((X  -  X4)'  *   (X  -  X4))^.5;
    L(j)=(r1-(d1 + ctb)) ^ 2+(r2 -(d2 + ctb)) ^ 2 ...
+(r3-(d3+ctb)) ^ 2+(r4-(d4+ctb)) ^ 2;

    delLx =(2/ r1)  *  (r1 -(d1 + ctb))  *  (X ...
        -X1)  +   (2  /  r2)   *   (r2  -   (d2  + ...
        ctb))  *  (X - X2) ...
        +(2/r3)*(r3-(d3+ctb))*(X-X3) ...
        +(2/ r4)*(r4-(d4+ctb))*(X-X4);
    
    delLctb  =  -2   *   ((r1   -   (d1  +  ctb))  +   (r2  -   (d2 ...
        +  ctb))   +  (r3  -   (d3  +  ctb))   +   (r4 ...
        -   (d4  +  ctb)));

    delLxdelLx = 2 *((r1 -(d1 + ctb))/ r1 ...
+(r2 -(d2 + ctb))/ r2 +(r3 ...
-(d3 + ctb))/ r3 ...
+(r4 -(d4 + ctb))/ r4)* eye(3);

    delLxdelLx=delLxdelLx+2*(((d1+ctb)/r1^3)...
        *(X - X1)*(X - X1)'...
+((d2 + ctb)  / r2^3)  *  (X - X2)*(X - X2)'...
+((d3 + ctb)/ r3^3)*(X - X3)*(X - X3)'...
+((d4 + ctb)  / r4^3)  *(X - X4)*(X - X4)');

    delLctbdelLx=-(2/r1)*(X-X1)-(2 / r2)*...
(X-X2)-(2/r3)*(X-X3)-(2/r4)...
*(X - X4);

    delLxdelLctb=-(2/r1)*(X-X1)'-(2/ r2)...
*(X- X2)'-(2/r3)*(X- X3)'...
-(2 / r4)  * (X - X4)';

    delLctbdelLctb = 2*4;

    D2 =[delLxdelLx delLctbdelLx;delLxdelLctb delLctbdelLctb];

    delX=-[1 0 0 0;0 1 0 0;0 0 1 0]  * ...
        inv(D2)*[delLx; delLctb];
    delctb=-[0 0 0 1]*inv(D2)*[delLx;delLctb];
    xx(j)=[1 0 0]* X;
    yy(j)=[0 1 0]* X;
    zz(j)=[0 0 1]* X;
    ctbb(j)= ctb; 
end

figure
X
tb = ctb / C
plot(L)
axis([1 10 0 5 *10^18])

figure
plot(xx);
hold on;
plot(yy);
hold on;
plot(zz);
legend('x', 'y', 'z');
axis([1 10 -1.5*10^7 1*10^7])
