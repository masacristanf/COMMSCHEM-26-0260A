%% FUNCTION teofas1
% Function that calculate theoretical fluorescence phasor of monoexponential decay (without time-window correction).
% 
% [fas] = teofas1(t,n,tf)
%
% ** INPUT:
% * t: lifetime value.
% * n: phasor order.
% * tf: decay duration.
% ** OUTPUT:
% * fas: phasor coordenates

function [fas] = teofas1(t,n,tf)
s=(2*pi*n)*(1/tf);
%% Phasor components calculations %%
rF1=(1/(1+s^2*t^2));
iF1=((s*t)/(1+s^2*t^2));
%% Output arrange %%
fas=[rF1,iF1];