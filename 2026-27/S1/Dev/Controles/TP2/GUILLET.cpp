#include <iostream>

struct Wagon{
    int numero = 0;
    int classe = 0;
	bool locoTete = false ;
	int locoTeteNum = 0;
	bool locoQueue = false ;
	int locoQueueNum = 0;
    Wagon* suivant = nullptr;
    Wagon* precedent = nullptr;

};
struct Train{
	int numTrain = 0 ;
	Wagon* tete = nullptr ;
	Wagon* queue = nullptr ;
};


void afficher(Train* train);


void creerLocoTete(Wagon*& wagon,int num);

void creerLocoQueue(Wagon*& wagon,int num);

void creerWagon(Wagon*& wagon,int classe, int num);

void creerTrain(Train*& train,Wagon* tete, Wagon* queue,int numtrain);

void ajoutWagon(Train* train, Wagon* wagon);

void collertrain(Train* train1, Train* &train2);

void vidertrain(Train*& train);

// ------------------------------------------------------------
// Main 
// ------------------------------------------------------------
int main()
{
	/********* train 1 *************/
    Train* train_1 = nullptr;
	afficher(train_1);
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout<<"**************************************************************************************************"<<std::endl;
	 /* création d'une Locomotive de tête */
	 Wagon* LocoTete = nullptr;
	 creerLocoTete(LocoTete,1001);
	 /* création d'une Locomotive de Queue  */
	Wagon* LocoQueue = nullptr;
	creerLocoQueue(LocoQueue,1002);
	  
/********* train 1 avec ses Locomotives ************************/	  
	creerTrain(train_1,LocoTete,LocoQueue,100);
	afficher(train_1);
	std::cout <<"***************Train 1 ***************"<<std::endl;
	/* création de waggons classe 1*/ 
    Wagon* wagon_1_1 = nullptr;
    creerWagon(wagon_1_1, 1, 11);

    Wagon* wagon_1_2 = nullptr;
    creerWagon(wagon_1_2, 1, 12);
	
	/* création de waggons classe 2*/ 
    Wagon* wagon_2_1 = nullptr;
    creerWagon(wagon_2_1, 2, 21);

    Wagon* wagon_2_2 = nullptr;
    creerWagon(wagon_2_2, 2, 22);

    Wagon* wagon_2_3 = nullptr;
    creerWagon(wagon_2_3, 2, 23);

    Wagon* wagon_2_4 = nullptr;
    creerWagon(wagon_2_4, 2, 24);
	
    ajoutWagon(train_1, wagon_2_4);
	ajoutWagon(train_1, wagon_2_1);
    ajoutWagon(train_1, wagon_1_1);
    ajoutWagon(train_1, wagon_2_2);
    ajoutWagon(train_1, wagon_1_2);
    ajoutWagon(train_1, wagon_2_3);
    afficher(train_1);
	
	
	
/************* train 2 avec ses locomotives *************/
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout<<"**************************************************************************************************"<<std::endl;
	std::cout <<"***************Train 2 ***************"<<std::endl;

	Train* train_2 = nullptr;

	/* création d'une Locomotive de tête  2*/
	Wagon* LocoTete2 = nullptr;
	 creerLocoTete(LocoTete2,2001);
	 /* création d'une Locomotive de Queue 2 */
	 Wagon* LocoQueue2 = nullptr;
	 creerLocoQueue(LocoQueue2,2002);
	 /*Création du second train */
	creerTrain(train_2,LocoTete2,LocoQueue2,200);

    Wagon* wagon_1_10 = nullptr;
    creerWagon(wagon_1_10, 1, 20011);
	ajoutWagon(train_2, wagon_1_10);
	
    Wagon* wagon_2_20 = nullptr;
    creerWagon(wagon_2_20, 2, 20021);
	ajoutWagon(train_2, wagon_2_20);
	
    afficher(train_2);
	
/******************** Coller deux series de wagons **********************/
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout <<"*************** Train 1 recupere les wagons et locomotives du train 2 ***************"<<std::endl;

	collertrain(train_1,train_2);
	afficher(train_1);
	
	
	
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout<<"**************************************************************************************************"<<std::endl;
std::cout<<"**************************************************************************************************"<<std::endl;
	std::cout <<"*************** Train Vide ***************"<<std::endl;
/****************** Vider le train ************************************/	
		vidertrain(train_1);
		afficher(train_1);
		
		
}

    // ------------------------------------------------------------
    // Afficher le train
    // ------------------------------------------------------------

void afficher(Train* train){
    if (train == nullptr){
		std::cout << "train  Vide " << std::endl;
        return;
	}
	std::cout << "Train numero " << train -> numTrain<< std::endl;
	std::cout << "Loco de tete numero  " << train -> tete -> locoTeteNum  <<  std::endl ;
	
    Wagon* courant = train -> tete -> suivant ;

    while (courant != train -> queue) {
		
		if(courant -> locoTete && courant -> precedent != nullptr){
			std::cout << "Loco intermédaire de tete numero " << courant -> locoTeteNum << std::endl;
		}
		else if(courant -> locoQueue && courant -> suivant != nullptr){
			std::cout << "Loco intermédaire de queue numero " << courant -> locoQueueNum << std::endl;
		}
        else{
			std::cout << "Wagon "
                  << courant -> numero
                  << " - classe "
                  << courant -> classe
                  << std::endl;
		}

        courant = courant->suivant;	
    }
	std::cout << "Loco de queue numero  " << train -> queue -> locoQueueNum  <<  std::endl;
}

    // ------------------------------------------------------------
    // Créer Locomotive de Tete
    // ------------------------------------------------------------

void creerLocoTete(Wagon*& wagon,int num){
	wagon = new Wagon ;
	wagon -> locoTeteNum = num ;
	wagon -> locoTete = true ;
}
    // ------------------------------------------------------------
    // Créer Locomotive de Queue
    // ------------------------------------------------------------

void creerLocoQueue(Wagon*& wagon,int num){
	wagon = new Wagon ;
	wagon -> locoQueueNum = num ;
	wagon -> locoQueue = true ;
}

    // ------------------------------------------------------------
    // Céer un train sans Wagon mais avec loco de tête et de queue
    // ------------------------------------------------------------

void creerTrain(Train*& train,Wagon* tete, Wagon* queue,int numtrain)
{	
	train = new Train;
	train->tete = tete;
	train->queue = queue;
	train->numTrain = numtrain;
	
	tete->suivant = queue;
	queue->precedent = tete;
}
    // ------------------------------------------------------------
    // Créer Wagon
    // ------------------------------------------------------------

void creerWagon(Wagon*& wagon,int classe, int num){
	// wagon = new Wagon;
	wagon = new Wagon;
	wagon->classe = classe;
	wagon->numero = num;
}


    // ------------------------------------------------------------
    // Ajouter Wagon
    // ------------------------------------------------------------
void ajoutWagon(Train* train, Wagon* wagon)
{
    Wagon* courant = train -> tete -> suivant ;

	if(courant == train -> queue) {
		wagon->suivant = train->queue;
		wagon->precedent = train->tete;
		
		train->queue->precedent = wagon;
		train->tete->suivant = wagon;
	} else {
		while(courant != train -> queue) {
			if(courant -> locoTete && courant -> precedent != nullptr) {
				courant = courant -> suivant;
				std::cout<<"if"<<std::endl;
			} else if (courant -> locoQueue && courant -> suivant != nullptr) {
				std::cout<<"elseif"<<std::endl;
			} else {
				if(courant->suivant->numero < wagon->numero) {
					wagon->suivant = courant->suivant;
					wagon->precedent = courant;
					
					courant->suivant->precedent = wagon;
					courant->suivant = wagon; 
					break;
				}
				
				courant = courant -> suivant;
			}
		}
	}
}


    // ------------------------------------------------------------
    // Coller deux  trains
    // ------------------------------------------------------------
void collertrain(Train* train1, Train* &train2){

	train2->tete->precedent = train1->queue;
	train1->queue->suivant = train2->tete;
	
	train1->queue = train2->queue;
	
	delete train2;
	train2 = nullptr;
}

    // ------------------------------------------------------------
    // Vider train
    // ------------------------------------------------------------
	
void vidertrain(Train* &train){
	Wagon* currentWagon = train->tete;
	Wagon* nextWagon = train->tete;
	
	
	while(currentWagon != nullptr) {
		nextWagon = currentWagon->suivant;
		
		delete currentWagon;
		
		currentWagon = nextWagon;
	}
	
	delete currentWagon;
	
	delete train;
	train = nullptr;	
}