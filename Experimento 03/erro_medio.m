function [erro] = untitled2(vetor1,vetor2)

erro = (1/length(vetor1))*sum((vetor1 - vetor2).^2);

end