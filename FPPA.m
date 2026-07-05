function [U]=FPPA(V,lambda,miu)
V=double(V);
gamma=(1/lambda)*miu;
[m,n]=size(V);
d=m*n;K=20;
v=V(:);
B_v=B_x(v,m,n);
y=B_v;
for k=1:K
    Bt_y=BT_z(y,m,n,d);
    BBt_y=B_x(Bt_y,m,n);
    I=B_v+y-lambda.*BBt_y;
    prox_vec=double(max(abs(I)-gamma,0).*sign(I));
    y=I-prox_vec;
end
Bt_yk=BT_z(y,m,n,d);
u=v-lambda.*Bt_yk;
U=uint8(reshape(u,m,n));
