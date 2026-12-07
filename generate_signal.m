function x = generate_signal(choice,A,f,t)

if choice == 1
    x = A*sin(2*pi*f*t);
elseif choice == 2
    x = A*cos(2*pi*f*t);
elseif choice == 3
    x = A*sign(sin(2*pi*f*t));
elseif choice == 4
    x = A*(2/pi)*asin(sin(2*pi*f*t));
else
    error('Invalid signal type')
end

end
