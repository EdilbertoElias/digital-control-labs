function[G0, T1, L]= parametrosFOPTD(y,h,DeltaT)

theta= zeros(1,3);
R= zeros(3);
f= zeros (1,3);

tamvetor= length(y);

for k= 1: tamvetor
    phi= [h*DeltaT*k -h -y(k)]';
    R= R + phi*phi';
    A = sum(y(1:k)) * DeltaT;
    f= f+ phi*A;
    
end


theta= inv(R) *f;

G0= theta(1);
L= theta(2)/G0;
T1= theta(3);
end
