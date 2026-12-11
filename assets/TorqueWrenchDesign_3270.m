% MAE 3270 - Final Design Project
% Torque Wrench Design
% Bennett Wehibe (bdw56)

%% Export MATLAB Output (Looked Up)

if isfile('TorqueWrenchDesign_Output.txt')
    delete('TorqueWrenchDesign_Output.txt');
end

diary('TorqueWrenchDesign_Output.txt');

%% Sample Calculation Inputs

% Load, Dimensions, and Mechanical Properties
name = 'Aluminum 7475-T7351';  % Material name
M = 600;            % Max torque (in-lbf)
L = 22;             % Length from drive to load (in)
h = 0.50;           % Width (in)
b = 0.80;           % Thickness (in)
E = 10.8e6;         % Young's modulus (psi)
nu = 0.3365;        % Poisson's ratio (Granta range average)
su = 50e3;          % Yield strength (psi)
KIC = 42.2e3;       % Fracture toughness (psi sqrt(in))
sfatigue = 34e3;    % Fatigue strength at 10^5 cycles, R = -1

rho = 0.102;        % Pound per cubic inch
cost = 2.87;        % Dollars per pound
recyclable = 'yes'; % Look for check mark
fresh_water_resistance = 'excellent';  % From database
machinability = 'good (250 sfm)';  % Machinability rating

%% Design Requirements

a = 0.04;            % Initial crack depth (in)
F = 1.12;            % Geometric factor (chosen from design)
N = 1e5;             % Required fatigue life (cycles)
R = -1;              % Stress ratio

u_required = 1;      % Minimum deflection (in)
X_o_required = 2;    % Minimum strength safety factor
X_K_required = 2;    % Minimum fracture safety factor
X_S_required = 1.5;  % Minimum fatigue safety factor

%% Stress and Deflection Analysis

I = b*h^3/12;           % Moment of inertia (in^4)
P = M/L;                % Applied force (lbf)

sigma_max = M*(h/2)/I;  % Maximum normal stress (psi)
u = P*L^3/(3*E*I);      % Load point deflection (in)

%% Safety Factor Calculations

% Strength
X_o = su/sigma_max;

% Crack Growth
K_I = F*sigma_max*sqrt(pi*a);
X_K = KIC/K_I;

% Fatigue
sigma_min = R*sigma_max;
sigma_m = (sigma_max + sigma_min)/2;
sigma_a = (sigma_max - sigma_min)/2;

X_S = sfatigue/sigma_a;

%% Environmental and Economic Calculations

V = L*b*h;                      % Volume (in^3)
weight = rho*V;                 % Weight (lb)
material_cost = cost*weight;    % Cost ($)


%% Outputs

fprintf('Material: %s\n', name);

% Stress and Deflection Analysis
fprintf('\n---Stress and Deflection Analysis---\n');

fprintf('load point deflection = %.3f in', u);
if u < u_required
    fprintf(' (fails this criterion)');
end
fprintf('\n');

fprintf('max normal stress = %.2f ksi\n', sigma_max/1000);

% Safety Factor Results
fprintf('\n---Safety Factor Results---\n');

fprintf('safety factor for strength = %.1f', X_o);
if X_o < X_o_required
    fprintf(' (fails this criterion)');
end
fprintf('\n');

fprintf('safety factor for crack growth = %.2f', X_K);
if X_K < X_K_required
    fprintf(' (fails this criterion)');
end
fprintf('\n');

fprintf('safety factor for fatigue = %.2f', X_S);
if X_S < X_S_required
    fprintf(' (fails this criterion)');
end
fprintf('\n');

% Environmental and Economic Factors
fprintf('\n---Environmental and Economic Factors---\n');

fprintf('weight = %.2f lb\n', weight);
fprintf('material cost = $%.2f\n', material_cost);
fprintf('Recyclable, %s\n', recyclable);
fprintf('Resistance to fresh water corrosion, %s\n', ...
    fresh_water_resistance);
fprintf('machinability rating, %s\n', machinability);

diary off; %For exporting output (Looked Up)
