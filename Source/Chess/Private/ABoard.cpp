// Fill out your copyright notice in the Description page of Project Settings.


#include "ABoard.h"

// Sets default values
AABoard::AABoard()
{
 	// No tick needed for chess
	PrimaryActorTick.bCanEverTick = false;

}

// Called when the game starts or when spawned
void AABoard::BeginPlay()
{
	Super::BeginPlay();
	
	UE_LOG(LogTemp, Warning, TEXT("Tabuleiro Inicializado!"));
}

// Called every frame
void AABoard::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

