#include "PlayerInputHandler.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

// Called to bind functionality to input
void APlayerInputHandler::SetupInputComponent()
{
	Super::SetupInputComponent();

	if (InputComponent)
	{
		// Bind movement events
		InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
		InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);

		// Bind look events
		InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
		InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);

		// Bind action events
		InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
		InputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
	}
}

// Handle forward/backward movement
void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		MoveForwardValue = Value;
		// Add movement logic here
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

// Handle right/left movement
void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		MoveRightValue = Value;
		// Add movement logic here
		AddMovementInput(GetActorRightVector(), Value);
	}
}

// Handle looking up/down
void APlayerInputHandler::LookUp(float Value)
{
	if (Value != 0.0f)
	{
		// Add look up/down logic here
		AddControllerPitchInput(Value);
	}
}

// Handle turning left/right
void APlayerInputHandler::Turn(float Value)
{
	if (Value != 0.0f)
	{
		// Add turn logic here
		AddControllerYawInput(Value);
	}
}

// Handle jump action
void APlayerInputHandler::Jump()
{
	// Add jump logic here
	// Example: GetCharacter()->Jump();
}

// Handle fire action
void APlayerInputHandler::Fire()
{
	// Add fire logic here
	// Example: Implement shooting functionality
}