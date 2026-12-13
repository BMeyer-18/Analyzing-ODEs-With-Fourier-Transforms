function transform = dft(signal)
    transform = zeros(1,length(signal));
    for k = 0:length(signal)-1
        for n = 0:length(signal)-1
            transform(k+1) = transform(k+1) + (signal(n+1) * exp(-1i*2*pi*k*n/length(signal)));
        end
    end
end