// Fill this file with Unreal Engine Player Input Handler implementation
#include "PlayerInputHandler.h"
#include "Engine/Engine.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"
#include "Components/InputComponent.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "InputMappingContext.h"

// Sets default values for this component's properties
UPlayerInputHandler::UPlayerInputHandler()
{
	// Set this component to be initialized when the game starts, and to be ticked every frame.
	// You can turn these features off to improve performance if you don't need them.
	PrimaryComponentTick.bCanEverTick = true;
}


// Called when the game starts
void UPlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();

	// Get the player controller
	APlayerController* PlayerController = Cast<APlayerController>(GetOwner());
	if (PlayerController)
	{
		// Get the local player subsystem
		if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(PlayerController->GetLocalPlayer()))
		{
			// Add the input mapping context
			Subsystem->AddMappingContext(InputMappingContext, 0);
		}

		// Bind input actions
		if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(PlayerController->InputComponent))
		{
			// Movement
			EnhancedInputComponent->BindAction(MoveAction, ETriggerEvent::Triggered, this, &UPlayerInputHandler::Move);
			
			// Look
			EnhancedInputComponent->BindAction(LookAction, ETriggerEvent::Triggered, this, &UPlayerInputHandler::Look);

			// Jump
			EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &UPlayerInputHandler::Jump);
			
			// Jump release
			EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Completed, this, &UPlayerInputHandler::StopJump);
		}
	}
}


// Called every frame
void UPlayerInputHandler::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// ...
}


void UPlayerInputHandler::Move(const FInputActionValue& Value)
{
	// Get the owning character
	ACharacter* Character = Cast<ACharacter>(GetOwner());
	if (Character && bCanMove)
	{
		// input is a Vector2D
		FVector2D MovementVector = Value.Get<FVector2D>();

		// find out which way is forward
		const FRotator Rotation = Character->GetActorRotation();
		const FRotator YawRotation(0, Rotation.Yaw, 0);

		// get forward vector
		const FVector ForwardDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);
	
		// get right vector 
		const FVector RightDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);

		// add movement 
		Character->AddMovementInput(ForwardDirection, MovementVector.Y);
		Character->AddMovementInput(RightDirection, MovementVector.X);
	}
}


void UPlayerInputHandler::Look(const FInputActionValue& Value)
{
	// input is a Vector2D
	FVector2D LookAxisVector = Value.Get<FVector2D>();
	
	if (APawn* ControlledPawn = Cast<APawn>(GetOwner()))
	{
		if (bCanLook)
		{
			// add yaw and pitch input to controller
			ControlledPawn->AddControllerYawInput(LookAxisVector.X);
			ControlledPawn->AddControllerPitchInput(LookAxisVector.Y);
		}
	}
}


void UPlayerInputHandler::Jump()
{
	ACharacter* Character = Cast<ACharacter>(GetOwner());
	if (Character && bCanJump)
	{
		Character->Jump();
	}
}


void UPlayerInputHandler::StopJump()
{
	ACharacter* Character = Cast<ACharacter>(GetOwner());
	if (Character)
	{
		Character->StopJumping();
	}
}