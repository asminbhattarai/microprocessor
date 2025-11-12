# Lab 8

Visit [site](https://8085emu.github.io/) for microprocessor 8085 toolkit simulator and run as instructions given below or refer to [report](../../report.pdf) for more details.

## Task

Write a program to perform the following operations:

(i) Add two 16-bit numbers (with carry).

(ii) Subtract two 16-bit numbers (with borrow).

## Code

For addition, code is available in [Lab 04](lab-04.asm).

For subtraction, code is available in [Lab 05](lab-05.asm).

## Instructions (matching code)

For task (i):
1. Visit [site](https://8085emu.github.io/) or any 8085 toolkit simulator.
2. Upload the code or run manually to set the code in memory:
    - Press `RESET` button to reset the memory.
    - Press `SET` button to set the memory.
    - Enter memory address **0042**.
    - Press `INR` button.
    - Enter data **21**.
    - Press `INR` button.
    - Enter data **11**.
    - Press `INR` button.
    - Enter data **11**.
    - Press `INR` button.
    - Enter data **01**.
    - Press `INR` button.
    - Enter data **22**.
    - Press `INR` button.
    - Enter data **22**.
    - Press `INR` button.
    - Enter data **09**.
    - Press `INR` button.
    - Enter data **22**.
    - Press `INR` button.
    - Enter data **08**.
    - Press `INR` button.
    - Enter data **00**.
    - Press `INR` button.
    - Enter data **3E**.
    - Press `INR` button.
    - Enter data **00**.
    - Press `INR` button.
    - Enter data **8F**.
    - Press `INR` button.
    - Enter data **32**.
    - Press `INR` button.
    - Enter data **07**.
    - Press `INR` button.
    - Enter data **00**.
    - Press `INR` button.
    - Enter data **AF**.
    - Press `INR` button.
    - Enter data **47**.
    - Press `INR` button.
    - Enter data **4F**.
    - Press `INR` button.
    - Enter data **67**.
    - Press `INR` button.
    - Enter data **6F**.
    - Press `INR` button.
    - Enter data **76**.
    - Press `INR` button.
3. Run the code:
    - Press `GO` button.
    - Enter memory address **0042**.
    - Press `EXEC` button to run whole code or `STEP` button to run one instruction at a time.
4. Check the output:
    - Press `SET` button to set the memory.
    - Enter memory address **0007**.
    - Press `INR` button. The opcode section shows **carry value** (00H = no carry, 01H = carry).
    - Press `INR` button. The opcode section shows **low byte of result** at 0008H.
    - Press `INR` button. The opcode section shows **high byte of result** at 0009H.

For task (ii):
1. Visit [site](https://8085emu.github.io/) or any 8085 toolkit simulator.
2. Upload the code or run manually to set the code in memory:
    - Press `RESET` button to reset the memory.
    - Press `SET` button to set the memory.
    - Enter memory address **0057**.
    - Press `INR` button.
    - Enter data **21**.
    - Press `INR` button.
    - Enter data **22**.
    - Press `INR` button.
    - Enter data **22**.
    - Press `INR` button.
    - Enter data **01**.
    - Press `INR` button.
    - Enter data **11**.
    - Press `INR` button.
    - Enter data **11**.
    - Press `INR` button.
    - Enter data **7D**.
    - Press `INR` button.
    - Enter data **91**.
    - Press `INR` button.
    - Enter data **6F**.
    - Press `INR` button.
    - Enter data **7C**.
    - Press `INR` button.
    - Enter data **98**.
    - Press `INR` button.
    - Enter data **67**.
    - Press `INR` button.
    - Enter data **22**.
    - Press `INR` button.
    - Enter data **0B**.
    - Press `INR` button.
    - Enter data **00**.
    - Press `INR` button.
    - Enter data **3E**.
    - Press `INR` button.
    - Enter data **00**.
    - Press `INR` button.
    - Enter data **9F**.
    - Press `INR` button.
    - Enter data **32**.
    - Press `INR` button.
    - Enter data **0A**.
    - Press `INR` button.
    - Enter data **00**.
    - Press `INR` button.
    - Enter data **AF**.
    - Press `INR` button.
    - Enter data **47**.
    - Press `INR` button.
    - Enter data **4F**.
    - Press `INR` button.
    - Enter data **67**.
    - Press `INR` button.
    - Enter data **6F**.
    - Press `INR` button.
    - Enter data **76**.
    - Press `INR` button.
3. Run the code:
    - Press `GO` button.
    - Enter memory address **0057**.
    - Press `EXEC` button to run whole code or `STEP` button to run one instruction at a time.
4. Check the output:
    - Press `SET` button to set the memory.
    - Enter memory address **000A**.
    - Press `INR` button. The opcode section shows **borrow flag** (00H = no borrow, FFH = borrow).
    - Press `INR` button. The opcode section shows **low byte of result** at 000BH.
    - Press `INR` button. The opcode section shows **high byte of result** at 000CH.
