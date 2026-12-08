#include <iostream>
#include <string>

struct Mesure
{
    float temperature;
    Mesure* suivante = nullptr;
};

void ajouterTete(Mesure*& tete, float temperature);
void afficher(const Mesure* tete);
int compter(const Mesure* tete);
float maximum(const Mesure* tete);
float moyenne(const Mesure* tete);
void vider(Mesure*& tete);

int main()
{
    Mesure* tete = nullptr;

    // ------------------------------------------------------------
    // Partie 1 : jeu de 10 temperatures imposees
    // On les ajoute dans l'ordre inverse afin de les retrouver
    // dans l'ordre du sujet lors de l'affichage.
    // ------------------------------------------------------------
    ajouterTete(tete, 14.0f);
    ajouterTete(tete, 19.5f);
    ajouterTete(tete, 22.0f);
    ajouterTete(tete, 16.5f);
    ajouterTete(tete, 17.0f);
    ajouterTete(tete, 21.5f);
    ajouterTete(tete, 20.0f);
    ajouterTete(tete, 18.5f);
    ajouterTete(tete, 15.0f);
    ajouterTete(tete, 12.5f);
	
	ajouterTete(tete, 13.8f);

    std::cout << "--- Jeu de donnees impose ---\n";
    afficher(tete);
    std::cout << "Nombre de mesures : " << compter(tete) << '\n';
    std::cout << "Temperature maximale : " << maximum(tete) << '\n';
    std::cout << "Temperature moyenne : " << moyenne(tete) << '\n';

    vider(tete);

    // ------------------------------------------------------------
    // Partie 2 : saisie utilisateur
    // ------------------------------------------------------------
    int n = 0;
    std::cout << "\nCombien de temperatures ? ";
    std::cin >> n;

    for (int i = 1; i <= n; ++i)
    {
        float valeur = 0.0f;
        std::cout << "Temperature " << i << " : ";
        std::cin >> valeur;
        ajouterTete(tete, valeur);
    }

    std::cout << "\n--- Liste saisie ---\n";
    afficher(tete);
    std::cout << "Nombre de mesures : " << compter(tete) << '\n';

    if (tete != nullptr)
    {
        std::cout << "Temperature maximale : " << maximum(tete) << '\n';
    }
    else
    {
        std::cout << "Temperature maximale : aucune mesure\n";
    }

    std::cout << "Temperature moyenne : " << moyenne(tete) << '\n';

    vider(tete);

    return 0;
}

void ajouterTete(Mesure*& tete, float temperature)
{
    Mesure* nouvelle = new Mesure;
    nouvelle->temperature = temperature;
    nouvelle->suivante = tete;
    tete = nouvelle;
}

void afficher(const Mesure* tete)
{
    if (tete == nullptr)
    {
        std::cout << "Liste vide\n";
        return;
    }

    const Mesure* courant = tete;

    while (courant != nullptr)
    {
        std::cout << courant->temperature << '\n';
        courant = courant->suivante;
    }
}

int compter(const Mesure* tete)
{
    int nombre = 0;
    const Mesure* courant = tete;

    while (courant != nullptr)
    {
        ++nombre;
        courant = courant->suivante;
    }

    return nombre;
}

float maximum(const Mesure* tete)
{
    // Le sujet precise que la liste n'est pas vide pour cette fonction.
    float maxi = tete->temperature;
    const Mesure* courant = tete->suivante;

    while (courant != nullptr)
    {
        if (courant->temperature > maxi)
        {
            maxi = courant->temperature;
        }

        courant = courant->suivante;
    }

    return maxi;
}

float moyenne(const Mesure* tete)
{
    if (tete == nullptr)
    {
        return 0.0f;
    }

    float somme = 0.0f;
    int nombre = 0;
    const Mesure* courant = tete;

    while (courant != nullptr)
    {
        somme += courant->temperature;
        ++nombre;
        courant = courant->suivante;
    }

    return somme / nombre;
}

void vider(Mesure*& tete)
{
    while (tete != nullptr)
    {
        Mesure* suivante = tete->suivante;
        delete tete;
        tete = suivante;
    }
}
