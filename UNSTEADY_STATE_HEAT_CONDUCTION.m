% 1D Unsteady Heat Conduction using FTCS Scheme

% Steap_1: Geometry known values from model:

xmax=0.2;                  % lenth of the rod in m
xmin=0;
N=10;                    % Number of nodes
dx=((xmax-xmin)/(N-1));      % Grid size
x=xmin:dx:xmax;          % Array x
dt=1e-3;              % Time step
tmax=0.5;                % Run simulation until 2 sec
t=0:dt:tmax;
alpha=0.05;              % Diffusion Co-efficient ( Material Property )

% Step_2: Initial Condition and Boundry condition:

Tinitial=ones(1,N)*20;
Ttip=20;
Tbase=200;

% Step_3: Solution:

d=alpha*(dt\(dx)^2);     % Stability Check condition=d<=0.5
Tcurrent=Tinitial;
for j=2:length(t)        % Time loop
    T=Tcurrent;          % Because for every next time step we need the previos time step temerature value.
    for i=1:N            % Space loop
        if i==1
            T(i)=Tbase;
        elseif i==N
            T(i)=Ttip;
        else
            T(i)=T(i)+d*(T(i+1)+T(i-1)-2*T(i));

    
        end
    
    end
Tcurrent=T;             % Update temperature values (to restore 2nd time step values)
time = j*dt;
plot(x,Tcurrent)

xlabel('Length of the rod [m]','FontSize',14)
ylabel('Temperature [^oC]','FontSize',14)
set(gca,'FontSize',16)

str1 = sprintf('Value of d = %d ', d);
str2 = sprintf('Time value = %d s ', time);

text(0.12,150, str1, 'FontSize',14);
text(0.12,130, str2, 'FontSize',14);

shg
pause(0.01)

end



