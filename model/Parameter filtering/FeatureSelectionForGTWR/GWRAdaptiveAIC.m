function AIC=GWRAdaptiveAIC(Nth, TrainDataNorm ,Function)
    AIC= GWRAdaptiveAICSemi(TrainDataNorm,TrainDataNorm,Function,Nth);
