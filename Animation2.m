%s Este programa grafica una curva de Lissajous y crea un video
clear, clc, close all;
paso = 1;
retardo = 0.01;
cont = 1;
t = 0:0.1:60;
xd = sin(8*pi*t/60); 
yd = cos (6*pi*t/60);
figure(1)
%Posiocion inicial
plot(xd(1),yd(1),'*r'); 
hold on, grid on, axis([-1.2 1.2 -1.2 1.31])
title('Curva de Lissajous animada'), xlabel('X [m]'), ylabel('Y [m]')
%Grafica circulo,size=200
H = scatter(xd(1),yd(1),200, 'MarkerEdgeColor', 'k','LineWidth',3);
tiempo = ['t = ',num2str(t(1)),' s'];
Ht = text(-0.5,1.1,tiempo,'color','b','Fontsize',12);
for i=2:paso:length(t)
    delete (H), delete (Ht)
    %Grafica linea entre 2 puntos [x1 x2],[y1 y2]
    T=plot([xd(i-1) xd(i)],[yd(i-1) yd(i)],'b','LineWidth',1.2);
    H = scatter(xd(i),yd(i),200, 'MarkerEdgeColor', 'k','LineWidth',3);
    tiempo=['t = ',num2str(t(i)),'s'];
    Ht = text(-0.5,1.1,tiempo,'color','b','Fontsize',12);
    F(cont)=getframe(gcf); %gcf=frame actual
    cont=cont+1;
    pause(retardo)
end

%% Crecion del video
% video = VideoWriter('LissajousCurve','Uncompressed AVI');
% open(video)
% writeVideo(video,F); %Necesita el objeto 'F' previamente generado en el ciclo
% close(video)
