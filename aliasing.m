% BSU - %
% Aliasing Demo
% aliasing.m
%
% This demo illustrates how aliasing and a pair of sine wave intereast.

% Written by Elisa H. Barney Smith
% April 2001, Revised Oct 2019
% Based on a LabView demo 
 
function aliasing(option)
 
if nargin >=1
 
 mag_sli1  = getappdata(0,'mag_sli1');
 mag_cur1  = getappdata(0,'mag_cur1');
 freq_sli1 = getappdata(0,'freq_sli1');
 freq_cur1 = getappdata(0,'freq_cur1');
 mag_sli2  = getappdata(0,'mag_sli2');
 mag_cur2  = getappdata(0,'mag_cur2');
 freq_sli2 = getappdata(0,'freq_sli2');
 freq_cur2 = getappdata(0,'freq_cur2');
 x_but     = getappdata(0,'x_but');
 samp_sli  = getappdata(0,'samp_sli');
 samp_cur  = getappdata(0,'samp_cur');

% =======================================
%              SHOW AREA
% =======================================
if strcmp(option, 'show_signals')==1
   
% Sampling Frequency
	input_val = get(samp_sli, 'Value');
	min_samp = 0;
	max_samp = 100;
	samp_freq = (max_samp - min_samp)*input_val+min_samp;
	samp_freq = round(samp_freq);
	samp_freq = min(max_samp, samp_freq);
	samp_freq = max(min_samp, samp_freq);
	set(samp_cur, 'String', num2str(samp_freq));

% Wave 1 Magnitude
	input_val = get(mag_sli1, 'Value');
	min_mag = 0;
	max_mag = 25;
	mag_val1 = (max_mag - min_mag)*input_val+min_mag;
	mag_val1 = round(mag_val1);
	mag_val1 = min(max_mag, mag_val1);
	mag_val1 = max(min_mag, mag_val1);
	set(mag_cur1, 'String', num2str(mag_val1));

% Wave 1 Frequency
   input_val = get(freq_sli1, 'Value');
	min_freq = 0;
	max_freq = 100;
	freq_val1 = (max_freq - min_freq)*input_val+min_freq;
	freq_val1 = round(freq_val1);
	freq_val1 = min(max_freq, freq_val1);
	freq_val1 = max(min_freq, freq_val1);
	set(freq_cur1, 'String', num2str(freq_val1));

% Wave 2 Magnitude
	input_val = get(mag_sli2, 'Value');
	min_mag = 0;
	max_mag = 25;
	mag_val2 = (max_mag - min_mag)*input_val+min_mag;
	mag_val2 = round(mag_val2);
	mag_val2 = min(max_mag, mag_val2);
	mag_val2 = max(min_mag, mag_val2);
	set(mag_cur2, 'String', num2str(mag_val2));

% Wave 2 Frequency
    input_val = get(freq_sli2, 'Value');
	min_freq = 0;
	max_freq = 100;
	freq_val2 = (max_freq - min_freq)*input_val+min_freq;
	freq_val2 = round(freq_val2);
	freq_val2 = min(max_freq, freq_val2);
	freq_val2 = max(min_freq, freq_val2);
	set(freq_cur2, 'String', num2str(freq_val2));
%[mag_val1 mag_val2 freq_val1 freq_val2 samp_val]
    % Get units of Frequency
    if get(x_but(1), 'value')==1
       units='rad';
    else
       units='hz ';
    end
        
    % ----------
    % Show time curve
    % ----------
    figure(2)
    hold off
    if strcmp(units,'rad')
       t_c = 0:(2*pi/(samp_freq*10)):(511*2*pi/samp_freq);
       x_c = mag_val1*sin(freq_val1*t_c)+ mag_val2*sin(freq_val2*t_c);
       t_s = 0:(2*pi/samp_freq):(511*2*pi/samp_freq);
       x_s = mag_val1*sin(freq_val1*t_s)+ mag_val2*sin(freq_val2*t_s);
    else % Hz
       t_c = 0:(1/(samp_freq*10)):(511*1/samp_freq);
       x_c = mag_val1*sin(2*pi*freq_val1*t_c)+ mag_val2*sin(2*pi*freq_val2*t_c);
       t_s = 0:(1/samp_freq):(511*1/samp_freq);
       x_s = mag_val1*sin(2*pi*freq_val1*t_s)+ mag_val2*sin(2*pi*freq_val2*t_s);
    end
    subplot(211);
    if get(x_but(3), 'value')==1
        plot(t_c,x_c);
        hold on
        stem(t_s(1:100),x_s(1:100));
        hold off
    else
        stem(t_s(1:100),x_s(1:100));
    end
    axis([0 t_s(100) -(mag_val1+mag_val2) (mag_val1+mag_val2)]);
    title('Two Sinusoid Curves');
    xlabel('time (t)');
    ylabel('magnitude')
    
    % ----------
    % Show Freq curve
    % ----------
    subplot(212);
    z = abs(fft(x_s))/256;
    f = 0:(samp_freq/511):samp_freq;
    plot(f,z)
    axis([0 max(f) 0 (mag_val1+mag_val2)]);
    title('Magnitude of FFT')
    if strcmp(units,'rad')
       xlabel('Frequency (rad/sec)')
    else
       xlabel('Frequency (Hertz)')
    end
    ylabel('Magnitude (Linear)')
    
    hold off
end	% end of 'show_signals'

% =======================================
%            RADIO BUTTONS
% =======================================
if strcmp(option, 'radio1')==1
    set(x_but(1), 'value', 1);
    set(x_but(2), 'value', 0);
    aliasing('show_signals');
end
if strcmp(option, 'radio2')==1
    set(x_but(1), 'value', 0);
    set(x_but(2), 'value', 1);
    aliasing('show_signals');
end

% =======================================
%            WIDGET CALLBACKS
% =======================================
 
if strcmp(option, 'samp_freq') == 1
% Sampling Frequency
	input_val = get(samp_sli, 'Value');
	min_samp = 0;
	max_samp = 100;
	samp_freq = (max_samp - min_samp)*input_val+min_samp;
	samp_freq = round(samp_freq);
	samp_freq = min(max_samp, samp_freq);
	samp_freq = max(min_samp, samp_freq);
	set(samp_cur, 'String', num2str(samp_freq));
    aliasing('show_signals');
end
 
if strcmp(option, 'mag_1') == 1
% Wave 1 Magnitude
	input_val = get(mag_sli1, 'Value');
	min_mag = 0;
	max_mag = 25;
	mag_val1 = (max_mag - min_mag)*input_val+min_mag;
	mag_val1 = round(mag_val1);
	mag_val1 = min(max_mag, mag_val1);
	mag_val1 = max(min_mag, mag_val1);
	set(mag_cur1, 'String', num2str(mag_val1));
   aliasing('show_signals');
end
if strcmp(option, 'freq_1') == 1
% Wave 1 Frequency
   input_val = get(freq_sli1, 'Value');
	min_freq = 0;
	max_freq = 100;
	freq_val1 = (max_freq - min_freq)*input_val+min_freq;
	freq_val1 = round(freq_val1);
	freq_val1 = min(max_freq, freq_val1);
	freq_val1 = max(min_freq, freq_val1);
   set(freq_cur1, 'String', num2str(freq_val1));
   aliasing('show_signals');
end

if strcmp(option, 'mag_2') == 1
% Wave 2 Magnitude
	input_val = get(mag_sli2, 'Value');
	min_mag = 0;
	max_mag = 25;
	mag_val2 = (max_mag - min_mag)*input_val+min_mag;
	mag_val2 = round(mag_val2);
	mag_val2 = min(max_mag, mag_val2);
	mag_val2 = max(min_mag, mag_val2);
	set(mag_cur2, 'String', num2str(mag_val2));
   aliasing('show_signals');
end
if strcmp(option, 'freq_2') == 1
% Wave 2 Frequency
   input_val = get(freq_sli2, 'Value');
	min_freq = 0;
	max_freq = 100;
	freq_val2 = (max_freq - min_freq)*input_val+min_freq;
	freq_val2 = round(freq_val2);
	freq_val2 = min(max_freq, freq_val2);
	freq_val2 = max(min_freq, freq_val2);
	set(freq_cur2, 'String', num2str(freq_val2));
   aliasing('show_signals');
end

% =======================================
%            HELP
% =======================================
if strcmp(option, 'quit_demo') == 1
    clear all
    close all
    return
end
if strcmp(option, 'help_gen') == 1
    ttlStr='About Aliasing Demo...';
    hlpStr= ...                                           
        ['                                             '  
         '            Sampling and Aliasing            '  
         '                                             '  
         ' The demo shows how the two pure sinusoidal  '  
         ' signals are affected by sampling.           '  
         '                                             '  
         ' The user can select the magnitude and phases'  
         ' of two sinusoids. These are then generated  '  
         ' at the specified sampling frequency.        '
         ' The time signal and the magnitude of its    '
         ' spectrum are displayed.                     '
         ' The effect of the signal frequency versus   '
         ' the sampling frequency can be observed by   '
         ' changing the input parameters.              '
         '                                             '];

    helpdlg(hlpStr,ttlStr);                               
end
if strcmp(option, 'help_Nyquist_Rate') == 1
    ttlStr='About Aliasing Demo...';
    hlpStr= ...                                           
        ['                                              '  
         '            Sampling and Aliasing             '  
         '                                              '  
         ' The Nyquist Rate is defined two ways:        '  
         '                                              '  
         ' If the sampling frequency is defined, the    '  
         ' Nyquist Rate is the sampling frequency.      '
         '                                              '  
         ' If only the maximum non-zero signal frequency'  
         ' is defined, the Nyquist Rate is twice that   '
         ' frequency.                                   '
         '                                              '  
         ' In this GUI, because the sampling frequency  '
         ' is defined, the first method applies.        '  
         '                                              '];
    helpdlg(hlpStr,ttlStr);                               
end
if strcmp(option, 'help_Nyquist_Freq') == 1
    ttlStr='About Aliasing Demo...';
    hlpStr= ...                                           
        ['                                              '  
         '            Sampling and Aliasing             '  
         '                                              '  
         ' The Nyquist Frequency is one half the        '
         ' Nyquist Rate.                                '  
         '                                              '  
         ' Signals with frequency content above the     '
         ' Nyquist frequency exhibit aliasing.          '  
         '                                              '  
         '                                              ' ];  
    helpdlg(hlpStr,ttlStr);                               
end
if strcmp(option, 'help_aliasing') == 1
    ttlStr='About Aliasing Demo...';
    hlpStr= ...                                           
        ['                                              '  
         '            Sampling and Aliasing             '  
         '                                              '  
         ' Aliasing is the effect seen when a signal is '
         ' undersampled. This occurs when the maximum   '
         ' frequency present in a signal is greater than'
         ' the Nyquist Frequency, or equivalently,      '
         ' greater than half the sampling rate.         '
         '                                              '  
         ' When aliasing occurs the sampling process    '
         ' causes the spectra to overlap.               '
         ' After sampling, the discrete signal can not  '
         ' be returned to a continuous signal without   '
         ' distortion being present.                    '
         '                                              '  
         ' The most common example of aliasing is when  '
         ' in a film a vehicle wheel appears to rotate  '
         ' backward.                                    '
         '                                              ' ];  
    helpdlg(hlpStr,ttlStr);                               
end


end	% end of 'nargin >=1'

if nargin == 0 % then first call to the program, so do main stuff
 
    % close all graphics windows so figures will wind up in the right window
    % close all;                    % should work, but not in ECSE version 4.0a
    delete(get(0, 'children'));     % should do same function as close all
    clear all

% =======================================
%            CREATE WIDGETS
% =======================================
    %  put the control buttons, sliders and
    %  text in the figure 1 of the module.
 
    % -----------------------------------
    % Create the figure and the tie to it
    % -----------------------------------
    fig1 = figure( 'Color', 'k', ...
		'units', 'normalized', ...
        'Position', [30/1152,250/900, 350/1152, 550/900], ...
        'NumberTitle', 'off', ...
        'Name', 'Aliasing Demo - Control Panel');
%         'Color', [0.831373 0.815686 0.784314], ...

 
    % ---------------
    % Title of frame
    % ---------------
    h1=uicontrol(fig1, ...
       'Style', 'text', ...
       'String', 'Explore Aliasing', ...
       'FontWeight', 'bold', ...
       'FontSize',10, ...
       'units', 'normalized', ...
       'Position',[0/350 510/550 350/350 30/550]);
    set(fig1,'color',get(h1,'backgroundcolor'));  
    % -----------------------------------------------
    % Frequency Units
    % -----------------------------------------------
    x_but(1) = uicontrol(fig1, ...
       'Style', 'radio', ...
       'String','Radians/second', ...
       'units', 'normalized', ...
       'Position',[70/350 380/550 140/350 30/550], ...
       'CallBack', 'aliasing(''radio1'');', ...
       'Value', 1);

    x_but(2) = uicontrol(fig1, ...
       'Style', 'radio', ...
       'String','Hz (Hertz)', ...
       'units', 'normalized', ...
       'Position',[70/350 350/550 140/350 30/550], ...
       'CallBack', 'aliasing(''radio2'');', ...
       'Value', 0);
    % -----------------------------------------------
    % Sampling Freq
    % -----------------------------------------------
    uicontrol(fig1, ...
       'Style', 'text', ...
       'String','Sampling Frequency', ...
       'units', 'normalized', ...
       'Position',[50/350 450/550 150/350 30/550]);
    uicontrol(fig1, ...
		'Style', 'text', ...
		'String','0', ...
		'units', 'normalized', ...
		'Position',[50/350 430/550 25/350 20/550]);
	uicontrol(fig1, ...
		'Style', 'text', ...
		'String','100', ...
		'units', 'normalized', ...
		'Position',[225/350 430/550 25/350 20/550]);
	samp_sli = uicontrol(fig1, ...
		'Style', 'slider', ...
		'Value', 50/100, ... 
		'units', 'normalized', ...
		'Position',[75/350 430/550 150/350 20/550], ...
		'CallBack', 'aliasing(''samp_freq'')');
	samp_cur = uicontrol(fig1, ...
		'Style', 'text', ...
		'String', '50', ...
		'units', 'normalized', ...
		'Position',[225/350 450/550 25/350 30/550]);
    uicontrol(fig1, ...
       'Style', 'text', ...
       'String', '(Hertz)', ...
       'units', 'normalized', ...
       'Position',[250/350 450/550 50/350 30/550]);

    % -----------------------------------------------
    % Sample Display Options
    % -----------------------------------------------
    x_but(3) = uicontrol(fig1, ...
       'Style', 'radio', ...
       'String','Display Continuous Signal also ?', ...
       'units', 'normalized', ...
       'Position',[200/350 365/550 140/350 30/550], ...
       'CallBack', 'aliasing(''show_signals'');', ...
       'Value', 1);

   
% -----------------------------------------------
% buttons for Wave #1
% -----------------------------------------------
    uicontrol(fig1, ...
       'Style', 'text', ...
       'String', 'Wave 1', ...
       'FontWeight', 'bold', ...
       'units', 'normalized', ...
       'Position',[60/350 290/550 150/350 30/550]);
    % Magnitude
    uicontrol(fig1, ...
       'Style', 'text', ...
       'String','Magnitude', ...
       'units', 'normalized', ...
       'Position',[50/350 265/550 80/350 25/550]);
    uicontrol(fig1, ...
		'Style', 'text', ...
		'String','0', ...
		'units', 'normalized', ...
		'Position',[50/350 245/550 25/350 20/550]);
	uicontrol(fig1, ...
		'Style', 'text', ...
		'String','25', ...
		'units', 'normalized', ...
		'Position',[225/350 245/550 25/350 20/550]);
	mag_sli1 = uicontrol(fig1, ...
		'Style', 'slider', ...
		'Value', 10/25, ... 
		'units', 'normalized', ...
		'Position',[75/350 250/550 150/350 20/550], ...
		'CallBack', 'aliasing(''mag_1'')');
	mag_cur1 = uicontrol(fig1, ...
		'Style', 'text', ...
		'String', '10', ...
		'units', 'normalized', ...
		'Position',[225/350 265/550 25/350 25/550]);
   % Frequency
   uicontrol(fig1, ...
       'Style', 'text', ...
       'String','Frequency', ...
       'units', 'normalized', ...
       'Position',[50/350 205/550 80/350 30/550]);
   uicontrol(fig1, ...
		'Style', 'text', ...
		'String','0', ...
		'units', 'normalized', ...
		'Position',[50/350 185/550 25/350 20/550]);
	uicontrol(fig1, ...
		'Style', 'text', ...
		'String','100', ...
		'units', 'normalized', ...
		'Position',[225/350 185/550 25/350 20/550]);
	freq_sli1 = uicontrol(fig1, ...
		'Style', 'slider', ...
		'Value', 10/100, ... 
		'units', 'normalized', ...
		'Position',[75/350 190/550 150/350 20/550], ...
		'CallBack', 'aliasing(''freq_1'')');
	freq_cur1 = uicontrol(fig1, ...
		'Style', 'text', ...
		'String', '10', ...
		'units', 'normalized', ...
		'Position',[225/350 205/550 25/350 25/550]);
    uicontrol(fig1, ...
       'Style', 'text', ...
       'String', '(Hertz)', ...
       'units', 'normalized', ...
       'Position',[250/350 205/550 50/350 25/550]);


% -----------------------------------------------
% buttons for Wave #2
% -----------------------------------------------
    uicontrol(fig1, ...
       'Style', 'text', ...
       'String', 'Wave 2', ...
       'FontWeight', 'bold', ...
       'units', 'normalized', ...
       'Position',[60/350 140/550 150/350 30/550]);
    % Magnitude
    uicontrol(fig1, ...
       'Style', 'text', ...
       'String','Magnitude', ...
       'units', 'normalized', ...
       'Position',[50/350 115/550 80/350 30/550]);
    uicontrol(fig1, ...
		'Style', 'text', ...
		'String','0', ...
		'units', 'normalized', ...
		'Position',[50/350 95/550 25/350 20/550]);
	uicontrol(fig1, ...
		'Style', 'text', ...
		'String','25', ...
		'units', 'normalized', ...
		'Position',[225/350 95/550 25/350 20/550]);
	mag_sli2 = uicontrol(fig1, ...
		'Style', 'slider', ...
		'Value', 5/25, ... 
		'units', 'normalized', ...
		'Position',[75/350 100/550 150/350 20/550], ...
		'CallBack', 'aliasing(''mag_2'')');
	mag_cur2 = uicontrol(fig1, ...
		'Style', 'text', ...
		'String', '5', ...
		'units', 'normalized', ...
		'Position',[225/350 115/550 25/350 30/550]);
   % Frequency
    uicontrol(fig1, ...
       'Style', 'text', ...
       'String','Frequency', ...
       'units', 'normalized', ...
       'Position',[50/350 55/550 80/350 30/550]);
    uicontrol(fig1, ...
		'Style', 'text', ...
		'String','0', ...
		'units', 'normalized', ...
		'Position',[50/350 35/550 25/350 20/550]);
	uicontrol(fig1, ...
		'Style', 'text', ...
		'String','100', ...
		'units', 'normalized', ...
		'Position',[225/350 35/550 25/350 20/550]);
	freq_sli2 = uicontrol(fig1, ...
		'Style', 'slider', ...
		'Value', 20/100, ... 
		'units', 'normalized', ...
		'Position',[75/350 40/550 150/350 20/550], ...
		'CallBack', 'aliasing(''freq_2'')');
	freq_cur2 = uicontrol(fig1, ...
		'Style', 'text', ...
		'String', '20', ...
		'units', 'normalized', ...
		'Position',[225/350 55/550 25/350 25/550]);
    uicontrol(fig1, ...
       'Style', 'text', ...
       'String', '(Hertz)', ...
       'units', 'normalized', ...
       'Position',[250/350 55/550 50/350 25/550]);


    % -----------------------------------------------
    % button for Refresh Data
    % -----------------------------------------------
    uicontrol(fig1, ...
                'Style', 'push', ...
                'String', 'Press Here to Refresh Data', ...
		'units', 'normalized', ...
                'Position',[50/350 5/550 250/350 30/550], ...
		'CallBack', 'aliasing(''show_signals'')');

    % -----------------------------------------------
    % button for Quit Demo
    % -----------------------------------------------
    % delay updating character bitmap until button is pressed
    uimenu(fig1, ...
                'CallBack','aliasing(''quit_demo'')', ...
                'Label', '  <Quit Demo>  ');

    % -----------------------------------------------
    % button for Help 
    % -----------------------------------------------
    % delay updating character bitmap until button is pressed
    help_menu = uimenu(fig1, ...
                'Label',' <Help>');
    uimenu(help_menu, ...
                'Label','General', ...
                'CallBack','aliasing(''help_gen'')');
    uimenu(help_menu, ...
                'Label','Nyquist Rate', ...
                'CallBack','aliasing(''help_Nyquist_Rate'')');
    uimenu(help_menu, ...
                'Label','Nyquist Freq', ...
                'CallBack','aliasing(''help_Nyquist_Freq'')');
    uimenu(help_menu, ...
                'Label','Aliasing', ...
                'CallBack','aliasing(''help_aliasing'')');

    setappdata(0,'mag_sli1',mag_sli1);
    setappdata(0,'mag_cur1',mag_cur1);
    setappdata(0,'freq_sli1',freq_sli1);
    setappdata(0,'freq_cur1',freq_cur1);
    setappdata(0,'mag_sli2',mag_sli2);
    setappdata(0,'mag_cur2',mag_cur2);
    setappdata(0,'freq_sli2',freq_sli2);
    setappdata(0,'freq_cur2',freq_cur2);
    setappdata(0,'x_but',x_but);
    setappdata(0,'samp_sli',samp_sli);
    setappdata(0,'samp_cur',samp_cur);

    % setup other figures
    figure(2)
    subplot(111)
    clf
    set(2, 'units', 'normalized', ...
                'Position', [400/1152 200/900 600/1152 550/900], ...
                'NumberTitle', 'off', ...
                'Name', 'Aliasing Demo - Display Window');
 
    axis('off')
    text(.2, .55, 'Select the combination of signal magnitudes and frequencies to use')
    text(.4, .5, 'and the samping frequency');
    text(.2, .45, 'then press ''Press Here to Refresh Data'' button')
    text(.4, .4, 'to update screen')

 
end % end of 'if nargin==0'
 