# Distributing Station
## Coding Structure
1. Modes
	- Start
		- Start the operation normally
	- Stop
		- Force stop the operation at any point of production
			- Local Stop: station-specific
			- Global Stop: for all stations
	- Reset
		- Establishing that the work area is assumed to be at the starting point and is ready to operate under normal conditions
2. Fault Handling
	- Local Handling: station-specific faults
		- Sensing Faults
			- type of faults that are explicitly inferred through sensors 
		- Logic Faults
			- type of faults that are implicitly inferred from sensor readings and states 
	- Global Handling: responses of local faults to all stations 
		- Force stop the whole stations safely
3. Operations
	- Dispensing
		- Prioritisation Sequence: dispense any workpiece in the priority area over those in the magazine stack
	- Post-Dispensing Information
		- Inflight: workpieces that are dispensed and assumed to be still inside the distributing station
		- Outcoming: workpieces that are dispensed and assumed to be leaving the distributing station 
	- Interstation Interlocking
		- Measuring Handshakes
			- communication between distributing and measuring station
			- control the outcoming workpiece that is allowable per measuring cues

## Per Module Details
template here
- **Module Type:** Function Block
- **Description:** 
- **Function/s:**

### Main
- encompasses and interrelates all the program modules 

`DIST_STN`
- **Module Type:** Program
- **Description:** The main program
- **Function/s:**
	- Entails the main program sequence

`PLC_PRG`
- **Module Type:** Program
- **Description:** Hardware-Code integration
- **Function/s:**
	- Input-Output mappings of the PLC and project code

### Documentation
- for documenting states, processes, and mode purposefully for troubleshooting and information cues

`state_LookUp`
- **Module Type:** Function
	- **Description:** Lookup table like but in a `case` programming form for state representation  
- **Function/s:**
	- A function that returns information about abnormality and accompanied message for a specific state code
	- Remove code redundancy when assigning a specific state in any part of the project

### Component Processing
- for any established logic, processed in such a way the interpretation of components (e.g. actuators and sensors) are expressed accordingly (e.g. verifications and reliability checks )
#### Actuators

`o_iv_state`
- **Module Type:** Function Block
- **Description:** Expressing ejector states
- **Function/s:**
	- Verify the current ejector state and translate for code interpretability in logic processing
#### Sensors



### Communication
- for interstation communication and handshakes
### Fault Handling
- for checking and correctly responding to faults in local and global effect
### Operation
- for the intended operation of the station under normal conditions