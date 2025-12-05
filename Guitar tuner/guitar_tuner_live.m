fs = 44100;
recorder = audiorecorder(fs,16,1); 

while 1
   disp('Play one string!')
   recordblocking(recorder, 4);
   signal = getaudiodata(recorder);

   N = length(signal);
   Xk = abs(fft(signal));
   Xk = Xk(1:N);
   f = fs*(0:N/2-1)/ N;
   [maxSig, maxF] = max(Xk);
   mainFreq = f(maxF);
   fprintf('Detected Frequency: %.2f Hz\n', mainFreq);

   if abs(mainFreq - 82.41) < 10 || abs(mainFreq / 2 - 82.41) < 8
       disp('String played: E (Tone E2)');
        if abs(mainFreq / 2 - 82.41) < 10
            tuner(mainFreq / 2, 82.41)
        else
            tuner(mainFreq, 82.41);
        end
      
   elseif abs(mainFreq - 110.00) < 10 || abs(mainFreq / 2 - 110.00) < 5
        disp('String played: A (Tone A2)');
        if abs(mainFreq / 2 - 110.00) < 10
            tuner(mainFreq / 2, 110.00)
        else
          tuner(mainFreq, 110.00);
        end
      
    elseif abs(mainFreq - 146.83) < 10 || abs(mainFreq / 2 - 146.83) < 8
        disp('String played: D (Tone D3)');
        if abs(mainFreq / 2 - 146.83) < 10
            tuner(mainFreq / 2, 146.83)
        else
          tuner(mainFreq, 146.83);
        end    
      
    elseif abs(mainFreq - 196.00) < 20 || abs(mainFreq / 2 -196.00) < 15
        disp('String played: G (Tone G3)');
        if abs(mainFreq / 2 - 196.00) < 10
            tuner(mainFreq / 2, 196.00);
        else    
          tuner(mainFreq, 196.00);
        end  

    elseif abs(mainFreq - 246.94) < 20 || abs(mainFreq / 2 - 246.94) < 8
        disp('String played: B (Tone B3)');
        if abs(mainFreq / 2 - 246.94) < 10
            tuner(mainFreq / 2, 246.94);
        else    
          tuner(mainFreq, 246.94);
        end
      
    elseif abs(mainFreq - 329.63) < 30 || abs(mainFreq / 2 - 329.63) < 20 || abs(mainFreq / 3 - 329.63) < 10 || abs(mainFreq / 4 - 329.63) < 10
        disp('String played: E (Tone E4)');
        if abs(mainFreq / 2 - 329.63) < 30
            tuner(mainFreq / 2, 329.63);
        elseif abs(mainFreq  / 3 - 329.63) < 10
            tuner(mainFreq / 3, 329.63);
        elseif abs(mainFreq  / 4 - 329.63) < 10
            tuner(mainFreq / 4, 329.63);    
        else    
            tuner(mainFreq, 329.63);
        end
    else
        disp('Invalid frequency, try again.')
      
    end     
  end


  function tuner(inputFreq, note)
      temp = [ 'Frequency: ', num2str(inputFreq) ];
      disp(temp);
      if abs(inputFreq - note) < 0.6
          disp('The string is tuned')
      elseif inputFreq < note
            disp('Strenghen the string');
      else
          disp(' Loosen the string');
      end
      disp('--------------');
  end