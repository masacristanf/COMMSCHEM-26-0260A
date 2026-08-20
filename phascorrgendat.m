%% FUNCION phascorrgendat
% Function that correct a decay phasor from exported fluorescence decay from SPT64 point ASCII file.
% 
% [fascorr] = phascorrgendat(ref,n,PN)
%
% ** INPUT:
% * ref: phasor reference.
% * n: phasor order.
% * PN: file path.
% ** OUTPUT:
% * fascorr: corrected phasor

function [fascorr] = phascorrgendat(ref,n,PN)
if nargin<3
    PN='C:\';
    if nargin<2
        n=1;
    end
end
[FN,PN]=uigetfile({'*.dat';'*.txt';'*.asc';'*.*'},'Open Decay',PN);
datb=importdata(fullfile(PN,FN),'\t');
fasdec=datb.data;
decfc=fastfas(transpose(fasdec(:,2)),transpose(fasdec(:,1)),n);
fasb=complex(decfc(1),decfc(2));
fascorr=fasb*ref;