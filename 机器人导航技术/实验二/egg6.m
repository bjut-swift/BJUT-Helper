N = 10; 
c = 3 * 10 ^ 8; %speed of light 
x1 = 7766188.44; y1 = - 21960535.34; 
z1 = 12522838.56; 
X1 = [x1 y1 z1]';
x2 = -25922679.66; y2 = -6629461.28; 
z2 = 31864.37; 
X2 = [x2 y2 z2]'; 
x3 = -5743774.02; y3 = -25828319.92; 
z3 = 1692757.72; 
X3 = [x3 y3 z3]'; 
x4 = -2786005.69; y4 = -15900725.8; 
z4 = 21302003.49; 
X4 = [x4 y4 z4]'; % locations of visible satellites 
d1 = 1022228206.42; d2 = 1024096139.11; 
d3 = 1021729070.63; d4 = 1021259581.09; 
d = [d1 d2 d3 d4]'; %pseudo distances, visible satellites to receiver 
x = 0; y = 0; z = 0; ctb = 0; %initial guess for receiver location and local clock error 
X = [x y z]'; % receiver position vector 
XX = [X' ctb]'; % state vector 
A = eye(4); %propogation of X and ctb 
P = 100000 * eye(4); %cov of X and ctb 
Q = 10000 * eye(4); %process disturbance on X and ctb 
R = 10 * eye(4); % measurement noise in di's NxN 

%%
for j = 1:N 
 xx(j) = [1 0 0] * X; 
 yy(j) = [0 1 0] * X; 
 zz(j) = [0 0 1] * X; 
 ctbb(j) = ctb; %for plotting 
 r1 = ((X - X1)' * (X - X1))^.5; 
 r2 = ((X - X2)' * (X - X2))^.5; 
 r3 = ((X - X3)' * (X - X3))^.5;
 r4 = ((X - X4)' * (X - X4))^.5; 
 h = [r1 - ctb r2 - ctb r3 - ctb r4 - ctb]';
 %h(x), di is the ith output 
 L(j) = (r1-ctb-d1)^2 + (r2-ctb-d2)^2 + (r3-ctb-d3)^2 + (r4-ctb-d4)^2; 
 % indication of convergence of the process 
 H1 = [(1 / r1) * (X - X1)', - 1];
 %partial of h wrt x, N rows, 4 columns 
 H2 = [(1 / r2) * (X - X2)', - 1]; 
 H3 = [(1 / r3) * (X - X3)', - 1]; 
 H4 = [(1 / r4) * (X - X4)', - 1]; 
 H = [H1; H2; H3; H4];
 %linearized output matrix 
 A = eye(4); %state transition matrix from linearization 
 P = A * P * A' + Q; 
 K = P * H' * inv(H * P * H' + R); 
 P = (eye(4) - K * H) * P; 
 residual = [d1 - h(1) d2 - h(2) d3 - h(3) d4 - h(4)]'; 
 XX = [X; ctb]; 
 XX = XX + K * (residual); 
 X = [eye(3); 0 0 0]' * XX; 
 ctb = [0 0 0 1] * XX; 
end 
figure 
plot(L) 
figure 
plot(xx) 
hold on 
plot(yy) 
hold on 
plot(zz)
%%
display(xx(N))
display(yy(N))
display(zz(N))