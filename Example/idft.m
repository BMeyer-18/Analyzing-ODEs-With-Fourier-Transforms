function signal = idft(transform)
    signal = zeros(1,length(transform));
    for n = 0:length(transform)-1
        for k = 0:length(transform)-1
            signal(n+1) = signal(n+1) + (transform(k+1) * exp(1i*2*pi*k*n/length(transform)));
        end
        signal(n+1) = (signal(n+1)/length(transform));
    end
    signal = real(signal);
end