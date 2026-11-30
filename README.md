# TP2 - Opérateur

## Représentation graphique de l'arbre XML

```
┌───────────┐
│ operateur │
└─────┬─────┘
      │        ┌────────┐
      └──(+)───┤ client │
               └───┬────┘
                   ├── @code
                   ├── @nom
                   │
                   │        ┌────────────┐
                   └──(+)───┤ abonnement │
                            └─────┬──────┘
                                  ├── @numero
                                  ├── @type (FIXE | GSM | FO)
                                  ├── @dateAb
                                  │
                                  │        ┌─────────┐
                                  └──(+)───┤ facture │
                                           └────┬────┘
                                                ├── @num
                                                ├── @dateFact
                                                ├── @montant
                                                └── @reglee (oui | non)
```


## Resultat

![Aperçu de la page HTML générée](images/Resultat.png)
