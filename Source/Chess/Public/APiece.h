// Fill out your copyright notice in the Description page of Project Settings.

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "APiece.generated.h"

UENUM(BlueprintType)
enum class EPieceType : uint8
{
    Pawn, Knight, Bishop, Rook, Queen, King
};

UENUM(BlueprintType)
enum class EPieceColor : uint8
{
    White, Black
};

UCLASS()
class CHESS_API AAPiece : public AActor
{
	GENERATED_BODY()
	
public:	
	// Sets default values for this actor's properties
	AAPiece();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

UPROPERTY(VisibleAnywhere, Category = "Components")
    UStaticMeshComponent* MeshComponent;

    // Esta macro permite-te atribuir o modelo 3D no editor, mas o ponteiro é gerido aqui
    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Visual")
    UStaticMesh* VisualMesh;

public:	
	// Called every frame
	virtual void Tick(float DeltaTime) override;

};
