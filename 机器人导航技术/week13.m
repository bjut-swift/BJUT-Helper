% 21071003 高立扬 机器人导航 第十三周作业
clear;
R=0.04; % 协方差为0.04
P=R;
xreal(1)=5.0; % 真实值是5.0
y(1)=5+sqrt(R)*randn; % 量测值
xest(1)=y(1); % 估计值初始化
for i=1:49
    xreal(i+1)=5; % 真实值数组推进
    y(i+1)=5+sqrt(R)*randn; % 量测值数组推进
    P=1/((1/P)+(1/R));
    K=P/(P+R);
    xest(i+1)=xest(i)+K*(y(i+1)-xest(i)); % 下一个量测值到达，使用批处理方法
end
% 进行绘图
figure
plot(y, '-b', 'LineWidth', 1.3)
hold on
plot(xest,'--r','LineWidth',1)
plot(xreal, '.-k', 'LineWidth',1.2)
legend('测量值','估计值','实际值')
title('21071003')