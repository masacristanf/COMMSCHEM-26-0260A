%% FUNCION phasrefgen1t
% Function that calculate a reference from a known decay from exported fluorescence decay from SPT64 ASCII file.
% 
% [reffac] = phasrefgen1t(t,n,PN)
%
% ** INPUT:
% * t: fluorescence lifetime.
% * n: phasor order.
% * PN: file path.
% ** OUTPUT:
% * reffac: phasor reference

function [reffac,PN] = phasrefgen1t(t,n,PN)
if nargin<3
    PN='C:\';
    if nargin<2
        n=1;
    end
end
[FN,PN]=uigetfile({'*.dat';'*.txt';'*.asc';'*.*'},'Open Reference Decay',PN);
datb=importdata(fullfile(PN,FN),'\t',2);
refdec=datb.data;
decfc=fastfas(transpose(refdec(:,2)),transpose(refdec(:,1)),n);
decf=complex(decfc(1),decfc(2));
teofc=teofas1(t,n,refdec(end,1));
teof=complex(teofc(1),teofc(2));
reffac=teof/decf;