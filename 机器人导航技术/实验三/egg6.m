% Every 30th pixel is plotted via the computer program with code given below. 
N = 480; M = 360; 
HFOV = pi / 4; VFOV = pi / 6; 
H = 2; % height of camera 
thetac = - pi / 8; %camera boresight pitch angle with respect to robot 
% camera yaw and roll wrt robot assumed to be zero. 
sir = 0; % yaw of robot wrt earth 
thetar = 0; % pitch of robot wrt earth 
phir = -pi/18; % roll of robot wrt earth 
%camera position wrt robot coordinate center which coincided with gps antenna 
xc = 0; yc = 0.5; zc = - 0.25; 
Xc = [xc yc zc]'; 
%robot position in earth coordinates, for simplicity taken to be zero here 
xe = 0; ye = 0; ze = 0; 
Xr = [xe ye ze]'; 
%rotation camera wrt robot 
Royc = [1 0 0; 0 1 0; 0 0 1]; 
Ropc = [1 0 0; 0 cos(thetac) -sin(thetac); 
 0 sin(thetac) cos(thetac)]; 
Rorc = [1 0 0; 0 1 0; 0 0 1]; 
Roc = Royc * Ropc * Rorc; 
%rotation robot wrt earth 
Royv = [cos(sir) -sin(sir) 0; sin(sir) cos(sir) 0;0 0 1]; 
Ropv = [1 0 0; 0 cos(thetar) -sin(thetar);0 sin(thetar) cos(thetar)]; 
Rorv = [ cos(phir) 0 sin(phir); 0 1 0; -sin(phir) 0 cos(phir)]; 
Rov = Royv * Ropv * Rorv;

%%
figure
for ii = 1:16
    for jj = 1:12
        i=ii*30; j=jj*30;
        xn=((2*j-M-1)/(M-1))*tan(HFOV/2);
        zn=((N+1-2*i)/(N-1))*tan(VFOV/2);
        si=-atan(xn); %像素的光束方位角
        theta=atan(zn/sqrt(1+xn^2)); % 像素光束的高度
        xhat=-cos(theta)*sin(si); %传感器的单位矩阵
        yhat=cos(theta)*cos(si);
        zhat=sin(theta);
        Xhat=[xhat yhat zhat]';
        num=-[0 0 1]*Rov*(Xc+[0 0 H]');
        %range computation
        denom=[0 0 1]*Rov*Roc*Xhat;
        range=num/denom;
        Xte=range*Rov*Roc*Xhat+Rov*Xc+Xr;
        %target in earth coords
        xx = Xte(1);
        yy = Xte(2);
        plot(yy, xx, '*')%plots ground coordinates for each pixel computation
        % 横轴是y坐标，纵轴是x坐标，因为这是相对于车坐标系来作图
        hold on
    end
end
%%
display(xx)
display(yy)