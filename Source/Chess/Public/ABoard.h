// Fill out your copyright notice in the Description page of Project Settings.

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "ABoard.generated.h"

UCLASS()
class CHESS_API AABoard : public AActor
{
	GENERATED_BODY()
	UPROPERTY(EditAnywhere, Category = "Xadrez")
    int32 TamanhoQuadrado = 100;
public:	
	// Sets default values for this actor's properties
	AABoard();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:	
	// Called every frame
	virtual void Tick(float DeltaTime) override;

};
