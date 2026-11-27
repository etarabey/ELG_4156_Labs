m = 0.1; 
M = 10; 
l = 1.5;
g = 9.81;
syms s theta v w u
f1 = v; 
f2 = w; 
f3 = (u+m*l*(w.^2)*sin(theta)-m*g*sin(theta)*cos(theta))/(M + m*sin(theta));
f4 = ((M+m)*g*sin(theta)-cos(theta)*(u+m*l*(w.^2)*sin(theta)))/(l*(M+m*(sin(theta).^2)));

xo = [0 0.1 0 0];
xo2 = [0 0.5 0 0];

op = [0,0,0,0]; 

a11 = subs(diff(f1,s),[s theta v w],op); 
a12 = subs(diff(f1,theta),[s theta v w],op); 
a13 = subs(diff(f1,v),[s theta v w],op); 
a14 = subs(diff(f1,w),[s theta v w],op); 

a21 = subs(diff(f2,s),[s theta v w],op); 
a22 = subs(diff(f2,theta),[s theta v w],op); 
a23 = subs(diff(f2,v),[s theta v w],op); 
a24 = subs(diff(f2,w),[s theta v w],op); 

a31 = subs(diff(f3,s),[s theta v w],op); 
a32 = subs(diff(f3,theta),[s theta v w],op); 
a33 = subs(diff(f3,v),[s theta v w],op); 
a34 = subs(diff(f3,w),[s theta v w],op); 

a41 = subs(diff(f4,s),[s theta v w],op); 
a42 = subs(diff(f4,theta),[s theta v w],op); 
a43 = subs(diff(f4,v),[s theta v w],op); 
a44 = subs(diff(f4,w),[s theta v w],op); 

A=eval([a11 a12 a13 a14;a21 a22 a23 a24;a31 a32 a33 a34;
a41 a42 a43 a44])

b11 = subs(diff(f1,u),[s theta v w],op);
b21 = subs(diff(f2,u),[s theta v w],op);
b31 = subs(diff(f3,u),[s theta v w],op);
b41 = subs(diff(f4,u),[s theta v w],op);

B = eval([b11;b21;b31;b41])

% Getting the state-vectors with initial conditions x0 and plotting them
% (assuming u = 0)

A_calc = double(subs(A,u,0));

t = 0:0.001:2.5; 
[t,x] = ode45(@(t,x) A_calc*x,t,xo); 
x1 = x(:,1); 
x2 = x(:,2); 
x3 = x(:,3); 
x4 = x(:,4); 

[t2,x_second] = ode45(@(t2,x_second) A_calc*x_second,t,xo2); 
x1_2 = x_second(:,1); 
x2_2 = x_second(:,2); 
x3_2 = x_second(:,3); 
x4_2 = x_second(:,4); 





figure(1); 
subplot(4,1,1); 
plot(t,x1,"LineWidth",2); 
hold on; 
plot(t2,x1_2,"LineWidth",2); 
hold off;
xlabel("Time t [s]"); 
ylabel("Displacement s [m]"); 
legend(["Task 1","Task 5 (x2(0)=0.01)"]); 
title("State Variable Plots of Linearized Inverse Pendulum"); 
subplot(4,1,2); 
plot(t,x2,"LineWidth",2); 
hold on; 
plot(t2,x2_2,"LineWidth",2); 
hold off;
xlabel("Time t [s]"); 
ylabel("Velocity v [m/s]"); 
legend(["Task 1","Task 5 (x2(0)=0.01)"]); 
subplot(4,1,3); 
plot(t,x3,"LineWidth",2); 
hold on; 
plot(t2,x3_2,"LineWidth",2); 
hold off;
xlabel("Time t [s]"); 
ylabel("Angle \theta [rad]"); 
legend(["Task 1","Task 5 (x2(0)=0.01)"]); 
subplot(4,1,4); 
plot(t,x4,"LineWidth",2); 
hold on; 
plot(t2,x4_2,"LineWidth",2); 
hold off;
xlabel("Time t [s]"); 
ylabel("Angular Velocity \omega [rad/s]"); 
legend(["Task 1","Task 5 (x2(0)=0.01)"]); 




