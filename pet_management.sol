// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PetManagement {

    struct Pet {
        string name;
        string species;
        uint age;
        bool isActive;
        string removalReason;
    }

    //Κάθε χρήστης --> πολλά κατοικίδια
    mapping(address => mapping(string => Pet)) private pets;

    //Έχει καταχωρηθεί ήδη κάποιο chip ID για τον χρήστη;
    mapping(address => mapping(string => bool)) private chipExists;

    //Καταχώρηση νέου κατοικίδιου
    function registerPet(string memory chipId, string memory name, string memory species, uint age) public {
        require(!chipExists[msg.sender][chipId], "Pet with this chip ID already exists for this user");

        pets[msg.sender][chipId] = Pet({
            name: name,
            species: species,
            age: age,
            isActive: true,
            removalReason: ""
        });

        chipExists[msg.sender][chipId] = true;
    }

    //Ενημέρωση ονόματος κατοικίδιου
    function updatePetName(string memory chipId, string memory newName) public {
        require(chipExists[msg.sender][chipId], "Pet not found");
        require(pets[msg.sender][chipId].isActive, "Pet is not active");

        pets[msg.sender][chipId].name = newName;
    }

    //Εξέλιξη ηλικίας κατοικίδιου
    function incrementPetAge(string memory chipId) public {
        require(chipExists[msg.sender][chipId], "Pet not found");
        require(pets[msg.sender][chipId].isActive, "Pet is not active");

        pets[msg.sender][chipId].age += 1;
    }

    //Δήλωση απομάκρυνσης κατοικίδιου
    function removePet(string memory chipId, string memory reason) public {
        require(chipExists[msg.sender][chipId], "Pet not found");
        require(pets[msg.sender][chipId].isActive, "Pet is already inactive");

        pets[msg.sender][chipId].isActive = false;
        pets[msg.sender][chipId].removalReason = reason;
    }

    //Ανάκτηση στοιχείων κατοικίδιου
    function getPet(string memory chipId) public view returns (string memory name, string memory species, uint age, bool isActive, string memory reason) {
        require(chipExists[msg.sender][chipId], "Pet not found");

        Pet memory pet = pets[msg.sender][chipId];
        return (pet.name, pet.species, pet.age, pet.isActive, pet.removalReason);
    }
}