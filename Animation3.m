% -- Este programa grafica una curva cinemática y crea un video
clear, clc, close all;
paso = 1;
retardo = 0.01;
cont = 1;

t = 0:0.01:1.11;
x0 = 0;
vx0 = 12;
y0 = 0;
vy0 = 0;
x = x0 + vx0*t;
y = y0 + vy0*t - 0.5*9.81*t.^2;

figure(1)
%line([0,0],[1,1])
xline(0)
hold on
yline(0)
hold on
yline(-6,':r')
hold on
plot(x,y,':r')
hold on
figure(1)
%Posiocion inicial
plot(x(1),y(1),'*r'); 
hold on, grid on, axis([-1.2 14 -7 1.31])
title('Tiro horizontal con gravedad'), xlabel('X [m]'), ylabel('Y [m]')
%Grafica circulo,size=200
H = scatter(x(1),y(1),200, 'MarkerEdgeColor', 'k','LineWidth',3);
tiempo = ['t = ',num2str(t(1)),' s'];
Ht = text(0.5,1.1,tiempo,'color','b','Fontsize',12);
for i=2:paso:length(t)
    delete (H), delete (Ht)
    %Grafica linea entre 2 puntos [x1 x2],[y1 y2]
    T=plot([x(i-1) x(i)],[y(i-1) y(i)],'b','LineWidth',1.2);
    H = scatter(x(i),y(i),200, 'MarkerEdgeColor', 'k','LineWidth',3);
    tiempo=['t = ',num2str(t(i)),'s'];
    Ht = text(0.5,1.1,tiempo,'color','b','Fontsize',12);
    F(cont)=getframe(gcf); %gcf=frame actual
    cont=cont+1;
    pause(retardo)
end

%% Crecion del video
% video = VideoWriter('Tiro_horizontal_con_gravedad','Uncompressed AVI');
% open(video)
% writeVideo(video,F); %Necesita el objeto 'F' previamente generado en el ciclo
% close(video)
