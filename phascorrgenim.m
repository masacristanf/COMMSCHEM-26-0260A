%% FUNCION phascorrgenim
% Function that correct a decay phasor from exported fluorescence decay from SPT64 image ASCII file.
% 
% [fascorr] = phascorrgenim(ref,n,PN)
%
% ** INPUT:
% * ref: phasor reference.
% * n: phasor order.
% * PN: file path.
% ** OUTPUT:
% * fascorr: corrected phasor

function [fascorr,PN] = phascorrgenim(ref,n,PN)
if nargin<3
    PN='C:\';
    if nargin<2
        n=1;
    end
end
[FN,PN]=uigetfile({'*.dat';'*.txt';'*.asc';'*.*'},'Abrir Decaimiento',PN);
datb=importdata(fullfile(PN,FN),'\t',2);
fasdec=datb.data;
fasdec=fasdec(:,end-1:end);
fasdec(any(isnan(fasdec),2),:)=[];
decfc=fastfas(transpose(fasdec(:,2)),transpose(fasdec(:,1)),n);
fasb=complex(decfc(1),decfc(2));
fascorr=fasb*ref;