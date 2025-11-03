// Fill this file with Unreal Engine Player Input Handler header
#pragma once

#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "InputActionValue.h"
#include "PlayerInputHandler.generated.h"

// Declaration of the UPlayerInputHandler class
UCLASS(ClassGroup=(Custom), meta=(BlueprintSpawnableComponent))
class PLAYERINPUT_API UPlayerInputHandler : public UActorComponent
{
	GENERATED_BODY()

public:
	// Sets default values for this component's properties
	UPlayerInputHandler();

protected:
	// Called when the game starts
	virtual void BeginPlay() override;

public:
	// Called every frame
	virtual void TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction) override;

	// Input mapping context
	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = Input)
	class UInputMappingContext* InputMappingContext;

	// Input actions
	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = Input)
	class UInputAction* MoveAction;

	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = Input)
	class UInputAction* LookAction;

	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = Input)
	class UInputAction* JumpAction;

	// Movement capability
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = Input)
	bool bCanMove = true;

	// Look capability
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = Input)
	bool bCanLook = true;

	// Jump capability
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = Input)
	bool bCanJump = true;

	// Input functions
	void Move(const FInputActionValue& Value);
	void Look(const FInputActionValue& Value);
	void Jump();
	void StopJump();
};