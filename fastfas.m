%% FUNCTION fastfas
% Function that calculate fluorescence phasor though fast DFT algorithm.
% 
% [fas] = fastfas(x,t,n)
%
% ** INPUT:
% * x: decay array.
% * t: temporal array.
% * n: phasor order.
% ** OUTPUT:
% * fas: phasor coordenates

function [fas] = fastfas(x,t,n)
dec=x;
tpc=t;
Fdec=0;
%% DFT calculation (Discret Fourier Transform, not FFT) %%
c=length(dec);
s=2*pi*n+1;
for r=1:c
        Fdec=Fdec+dec(r)*exp(1i*(r-1)*(s-1)/c);
end
%% Phasor components calculations %%
rFdec=real(Fdec).*tpc;
iFdec=imag(Fdec).*tpc;
ar=sum(dec)*tpc;
rF1=rFdec/ar;
iF1=iFdec/ar;
%% Output arrange %%
fas=[rF1,iF1];