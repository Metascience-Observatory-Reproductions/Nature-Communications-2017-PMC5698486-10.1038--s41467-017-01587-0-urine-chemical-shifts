% Regenerate the chemical-shift tables of PMC5698486 (Takis et al., Nat Commun 2017; 8: 1662)
% from MATLAB's default random stream. Runs in MATLAB and in GNU Octave.
%
% MATLAB's default generator (a fresh session, or rng('default')) is the Mersenne Twister seeded
% with 5489. Octave has no rng('default'), so the same Mersenne Twister state is loaded from
% mt19937_seed5489_state.txt (624 state words plus the position word, as Octave expects); the first
% two draws are then 0.8147 and 0.9058, MATLAB's well-known first values.
%
% recipes.csv columns: sheet_id, col (2 = B ... 5 = E), row0, row1, const, c1,o1, c2,o2, c3,o3, c4,o4
%   generated(row0+k) = const + c1*u(o1+k+1) + c2*u(o2+k+1) + c3*u(o3+k+1) + c4*u(o4+k+1)
% supplementary_values.csv columns: sheet_id, col, row (Excel row), value (the published cell)

if exist('OCTAVE_VERSION', 'builtin')
  rand('state', load('mt19937_seed5489_state.txt'));
else
  rng('default');
end
TOL = 2e-14;

R = dlmread('recipes.csv', ',', 1, 0);
P = dlmread('supplementary_values.csv', ',', 1, 0);
nsheet = max(P(:,1)) + 1;
V = nan(nsheet, 5, max(P(:,3)));
V(sub2ind(size(V), P(:,1)+1, P(:,2), P(:,3))) = P(:,4);

nstream = 0;
for i = 1:size(R,1)
  n = R(i,4) - R(i,3) + 1;
  nstream = max([nstream, R(i,7:2:13) + n]);
end
u = rand(nstream, 1);

ncell = 0; nok = 0; maxd = 0;
for i = 1:size(R,1)
  n = R(i,4) - R(i,3) + 1;
  gen = R(i,5) * ones(n, 1);
  for j = 1:4
    gen = gen + R(i,4+2*j) * u(R(i,5+2*j)+1 : R(i,5+2*j)+n);
  end
  pub = squeeze(V(R(i,1)+1, R(i,2), R(i,3):R(i,4)));
  d = abs(pub(:) - gen);
  ncell = ncell + n;
  nok = nok + sum(d <= TOL);
  maxd = max(maxd, max(d));
end

fprintf('first draws: %.4f %.4f\n', u(1), u(2));
fprintf('max |published - generated| = %.2g\n', maxd);
fprintf('%d of %d cells reproduced in MATLAB/Octave (%d block columns).\n', nok, ncell, size(R,1));
