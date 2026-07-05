function [Bt_y] = BT_z(B_v,m,n,d)
p=B_v(1:d,:);
q=B_v(d+1:2*d,:);
P=reshape(p,m,n);
Q=reshape(q,m,n);
B1t_y=[];
for i=1:n
    add=-diff(P(:,i));
    add(1)=-P(2,i);
    B1t_y=[B1t_y;[add;P(m,i)]];
end
B2t_y(1:m,1)=-Q(:,2);
for i=3:n
    B2t_y=[B2t_y;Q(:,i-1)-Q(:,i)];
end
B2t_y=[B2t_y;Q(:,n)];
Bt_y=B1t_y+B2t_y;
end