clear all
close all
clc
n=10;
L=1
C=332
w=n*pi*C/L
t=100;
u=zeros(n,n);
T=linspace(0,1,n)
x=linspace(0,L,n)
y=linspace(0,L,n)
u(1,:)=0;
u(L,:)=0;
u(:,1)=0;
u(:,t)=cos(w*T)
itr=n
for j=2:itr-1
  for i=2:itr-1
     u(i,j)=(u(i,j+1)+u(i,j-1)-C^2*(u(i+1,j)+u(i-1,j)))/2*(C^2-1)
   end
 end
figure(1)
plot(T,u(:,1)) 
xlabel('abcisse');
ylabel('ordonnee')
axis equal
hold on 
figure(2)
plot(T,u(:,2)) 
hold on
figure(3)
plot(T,u)
xlabel('abcisse');
ylabel('ordonnee')
figure(4)
subplot(3,1,1)
plot(T,u(:,1))
subplot(3,1,2)
plot(T,u(:,2))
subplot(3,1,3)
plot(T,u)

% fin du code


