# **Smart Washing Machine Fuzzy Logic Controller**

This repository contains the design and implementation of a Fuzzy Logic Controller for a smart washing machine, built using MATLAB. The system automatically determines the optimal wash cycle time based on the amount of dirt and the size of the laundry load.

## **Project Overview**

This project satisfies the following system requirements:

* **Inputs:** Dirt Level, Load Size  
* **Output:** Cycle Time  
* **Fuzzy Rules:** 9 comprehensive rules mapping inputs to the output.

### **1\. System Variables and Fuzzy Sets**

**Input 1: Dirt Level (Scale: 0 \- 100\)**

* **Low:** Triangle MF \[-50 0 50\]  
* **Medium:** Triangle MF \[0 50 100\]  
* **High:** Triangle MF \[50 100 150\]

**Input 2: Load Size (Scale: 0 \- 100\)**

* **Small:** Triangle MF \[-50 0 50\]  
* **Medium:** Triangle MF \[0 50 100\]  
* **Large:** Triangle MF \[50 100 150\]

**Output: Cycle Time (Scale: 0 \- 120 Minutes)**

* **Short:** Triangle MF \[-60 0 60\]  
* **Medium:** Triangle MF \[0 60 120\]  
* **Long:** Triangle MF \[60 120 180\]

### **2\. Fuzzy Rules**

To ensure a smooth transition of cycle times, the following 9 rules were implemented using the Mamdani inference method:

1. **If** (Dirt Level is Low) **and** (Load Size is Small) **then** (Cycle Time is Short)  
2. **If** (Dirt Level is Low) **and** (Load Size is Medium) **then** (Cycle Time is Short)  
3. **If** (Dirt Level is Low) **and** (Load Size is Large) **then** (Cycle Time is Medium)  
4. **If** (Dirt Level is Medium) **and** (Load Size is Small) **then** (Cycle Time is Short)  
5. **If** (Dirt Level is Medium) **and** (Load Size is Medium) **then** (Cycle Time is Medium)  
6. **If** (Dirt Level is Medium) **and** (Load Size is Large) **then** (Cycle Time is Long)  
7. **If** (Dirt Level is High) **and** (Load Size is Small) **then** (Cycle Time is Medium)  
8. **If** (Dirt Level is High) **and** (Load Size is Medium) **then** (Cycle Time is Long)  
9. **If** (Dirt Level is High) **and** (Load Size is Large) **then** (Cycle Time is Long)

## **How to Run the Code**

1. Ensure you have MATLAB installed with the **Fuzzy Logic Toolbox**.  
2. Download or clone this repository.  
3. Open washing\_machine\_controller.m in MATLAB.  
4. Click **Run**.  
5. The script will automatically generate the Fuzzy Inference System (FIS), plot the membership functions, and open the interactive Rule Viewer.

## **Visualizations & Results**

*(Note: The code automatically generates these plots. Run the script and take screenshots to place them here.)*

### **Membership Functions**

The following graph visualizes the triangular membership functions defined for the Dirt Level, Load Size, and Cycle Time.

### **Rule Viewer Interface**

The interactive rule viewer allows users to input specific values for Dirt Level and Load Size to see the calculated defuzzified Cycle Time.