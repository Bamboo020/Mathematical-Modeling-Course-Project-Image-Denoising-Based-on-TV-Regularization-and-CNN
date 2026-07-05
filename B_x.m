function [B_v]=B_x(v,m,n)
V=reshape(v,m,n);
B1_v=[];
for i=1:n
    diff_B1=diff(V(:,i));
    B1_v=[B1_v;[0;diff_B1]];
end
B2_v=zeros(m,1);
for i=2:n
    B2_v=[B2_v;V(:,i)-V(:,i-1)];
end
B_v=[B1_v;B2_v];