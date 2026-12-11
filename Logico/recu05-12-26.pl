:- discontiguous tieneInfracciones/2.
:- discontiguous esGrave/1. 
/*racers*/
licenciaProfecional(meteoro).
licenciaProfecional(cruella).
registro([toretto,meteoro,pierre,patan,cruella,alfred]).
estaRegistrado(Conductor):- 
    registro(ConductoresRegistrados), 
    member(Conductor,ConductoresRegistrados).
autoescuela(laFuriosa,[toretto]).
autoescuela(elVolante,[meteoro,pierre]).
autoescuela(laPrudente,[alfred]).
tieneInfracciones(toretto,[velocidad(180,avenida),semaforoEnRojo]).
tieneInfracciones(meteoro,[velocidad(190,autopista),celular]).
tieneInfracciones(pierre,[velocidad(70,avenida),estacionamiento(dobleFila),siCinturon([pierre,patan])]).
tieneInfracciones(cruella,[alcoholemia(0.8),sinCinturon([pongo,perdita,lucky])]).
esCopiloto(patan,pierre).
tieneInfracciones(Multado,Infracciones):-
    esCopiloto(Multado,Conductor),
    tieneInfracciones(Conductor,Infracciones).
/*¿A usted le parece oficial?*/
cometioAlgoGrave(Conductor):- 
    tieneInfracciones(Conductor,Infracciones), 
    member(Infraccion,Infracciones),
    esGrave(Infraccion).
esGrave(semaforoEnRojo).
esGrave(estacionamiento(rampa)).
esGrave(alcoholemia(Graduacion)):-
    Graduacion > 1.
esGrave(velocidad(Velocidad,Via)):-
    velocidadMaxima(Via,VelocidadMaxima),
    Velocidad > VelocidadMaxima + 40.
velocidadMaxima(avenida,60).
velocidadMaxima(autopista,130).
esGrave(sinCinturon(PasajerosSinCinturon)):-
    length(PasajerosSinCinturon,Cantidad),
    Cantidad > 2.
/*Pisteanding like a champ*/
formaTemerarios(Escuela):-
    autoescuela(Escuela,Egresados),
    member(Conductor,Egresados),
    cometioAlgoGrave(Conductor).
/*Aqui no ha pasado nada...*/
conservaLaHabilitacion(Escuela):-
    autoescuela(Escuela,_),
    forall(egresadoProfecional(Escuela,Egresado),not(cometioAlgoGrave(Egresado))).
egresadoProfecional(Escuela,Egresado):-
    autoescuela(Escuela,Egresados),
    member(Egresado,Egresados),
    licenciaProfecional(Egresado).
/*¿Que te puedo cobrar?*/
totalMultas(Conductor,TotalMultas):-
    tieneInfracciones(Conductor,Infracciones),
    findall(Multa,(member(Infraccion,Infracciones),multaCorrespondiente(Infraccion,Multa)),Multas),
    sumlist(Multas,TotalMultas).
totalMultas(Conductor,0):-
    not(tieneInfracciones(Conductor,_)).
multaCorrespondiente(Infraccion,10000):-
    not(esGrave(Infraccion)).
multaCorrespondiente(Infraccion,30000):-
    esGrave(Infraccion),
    not(extraMultaGrave(Infraccion,_)).
multaCorrespondiente(Infraccion,Multa):-
    esGrave(Infraccion),
    extraMultaGrave(Infraccion,Extra),
    Multa is 30000 + Extra.
extraMultaGrave(velocidad(Velocidad,Via),Extra):-
    velocidadMaxima(Via,VelocidadMaxima),
    Extra is ((Velocidad - VelocidadMaxima) * 1000).
extraMultaGrave(alcoholemia(_),5000).