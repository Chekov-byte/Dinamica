% Grafica de diferentes circulos
%Circulos
figure (1)
scatter(0,0,1, 'MarkerEdgeColor', 'k','LineWidth',3);
hold on
scatter(0,1,2, 'MarkerEdgeColor', 'r','LineWidth',3);
hold on
scatter(1,1,10, 'MarkerEdgeColor', 'g','LineWidth',3);
hold on
scatter(1,2,20, 'MarkerEdgeColor', 'b','LineWidth',3);
hold on
scatter(2,2,100, 'MarkerEdgeColor', 'y','LineWidth',3);
hold on
scatter(2,4,200, 'MarkerEdgeColor', 'c','LineWidth',3);

%Triangulo
hold on
patch([0 0.5 1], [0 1 0], [1 0 0])
hold on
patch([1 1.5 2], [0 1 0], [0 1 0])
hold on
patch([0 1 2], [2 1 2], [0 0 1])

%Rectangulo
hold on
patch([0.8 1.2 1.2 0.8], [3 3 4 4], [1 1 0])
hold on
patch([3 3.1 3.1 3], [3 3 3.3 3.3], [1 0 1])

%Pentágono
hold on
patch([2 2.1 2.1 2 1.8], [3 3 3.3 3.3 3.15], [0 1 1])