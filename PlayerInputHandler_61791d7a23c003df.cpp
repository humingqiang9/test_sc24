#include "PlayerInputHandler.h"
#include "Engine/Engine.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
    // Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;

    // Initialize movement variables
    MoveForwardValue = 0.0f;
    MoveRightValue = 0.0f;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
    
    if (GEngine)
    {
        GEngine->AddOnScreenDebugMessage(-1, 5.0f, FColor::Green, TEXT("Player Input Handler Initialized"));
    }
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);

    // Handle movement based on input values
    // This would typically be connected to a character's movement component
}

void APlayerInputHandler::HandleMoveForward(float Value)
{
    MoveForwardValue = Value;
    
    if (GEngine)
    {
        GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Blue, 
            FString::Printf(TEXT("Move Forward: %f"), Value));
    }
}

void APlayerInputHandler::HandleMoveRight(float Value)
{
    MoveRightValue = Value;
    
    if (GEngine)
    {
        GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Blue, 
            FString::Printf(TEXT("Move Right: %f"), Value));
    }
}

void APlayerInputHandler::HandleJump()
{
    if (GEngine)
    {
        GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Yellow, TEXT("Jump Input Received"));
    }
}

void APlayerInputHandler::HandleFire()
{
    if (GEngine)
    {
        GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Red, TEXT("Fire Input Received"));
    }
}