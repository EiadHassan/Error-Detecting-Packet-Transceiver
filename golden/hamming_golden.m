% Hamming (15,11) golden reference -- MATLAB / Octave
% RTL format: {data[10:0], parity[3:0]}
clear; clc;
if exist('OCTAVE_VERSION','builtin')
    pkg load communications;
end

%% Local functions (before use for Octave)
function p = tx_parity(data)
    b = @(k) bitand(bitshift(data,-k),1);
    p3 = mod(b(0)+b(1)+b(2)+b(4)+b(6)+b(7)+b(10),2);
    p2 = mod(b(2)+b(3)+b(4)+b(5)+b(7)+b(9)+b(10),2);
    p1 = mod(b(1)+b(2)+b(3)+b(4)+b(6)+b(8)+b(9),2);
    p0 = mod(b(0)+b(1)+b(2)+b(3)+b(5)+b(7)+b(8),2);
    p = 8*p3 + 4*p2 + 2*p1 + p0;
end

function cw = tx_encode(data)
    cw = bitor(bitshift(data,4),tx_parity(data));
end

function [syn,err] = rx_check(cw)
    data = bitshift(cw,-4);
    syn = bitxor(tx_parity(data),bitand(cw,15));
    err = (syn ~= 0);
end

%% 1. Verify built-in encoder and bit mapping
% Determine the parity signature of each individual data bit.
G = zeros(11,4);
P = zeros(11,4);
for i = 1:11
    msg = zeros(1,11); msg(i) = 1;
    cb = encode(msg,15,11,'hamming'); cb = cb(:).';
    assert(isequal(cb(5:15),msg),'Unexpected built-in data positions');
    G(i,:) = cb(1:4);
    P(i,:) = dec2bin(tx_parity(2^(11-i)),4)-'0';
end
% Match data positions by their four-bit parity signatures.
[found,map] = ismember(P,G,'rows');
assert(all(found) && numel(unique(map)) == 11,'Mapping failed');

header = tx_encode(hex2dec('7EB'));
assert(header == hex2dec('7EBE'),'Header mismatch');
msg = dec2bin(hex2dec('7EB'),11)-'0';
mapped = zeros(1,11); mapped(map) = msg;
cb = encode(mapped,15,11,'hamming'); cb = cb(:).';
disp('Built-in header after mapping to RTL order:');
disp([msg cb(1:4)]);
assert(isequal([msg cb(1:4)],dec2bin(header,15)-'0'));

%% 2. TX vectors: input, expected header, expected payload (hex)
script_dir = fileparts(mfilename('fullpath'));
tx_file = fullfile(script_dir, 'tx_vectors.txt');
rx_file = fullfile(script_dir, 'rx_vectors.txt');

inputs = hex2dec(['7AB'; '123'; '7EB'; '000'; '7FF']);
fid = fopen(tx_file,'w');
assert(fid >= 0,'Cannot open TX file');
for i = 1:numel(inputs)
    data = inputs(i);
    cw = tx_encode(data);
    % Independently cross-check each exported payload with encode().
    msg = dec2bin(data,11)-'0';
    mapped = zeros(1,11); mapped(map) = msg;
    cb = encode(mapped,15,11,'hamming'); cb = cb(:).';
    assert(isequal([msg cb(1:4)],dec2bin(cw,15)-'0'));
    fprintf(fid,'%03X %04X %04X\n',data,header,cw);
end
fclose(fid);

%% 3. RX vectors: received word, syndrome, error flag (hex)
% Test both header and payload with zero, one and two flipped bits.
words = [header, tx_encode(hex2dec('123'))];
masks = [0 1 16 3 48];
fid = fopen(rx_file,'w');
assert(fid >= 0,'Cannot open RX file');
for cw = words
    for mask = masks
        received = bitxor(cw,mask);
        [syn,err] = rx_check(received);
        assert(err == (mask ~= 0),'Unexpected syndrome result');
        fprintf(fid,'%04X %X %d\n',received,syn,err);
    end
end
fclose(fid);

disp('TX vectors:'); type(tx_file);
disp('RX vectors:'); type(rx_file);
