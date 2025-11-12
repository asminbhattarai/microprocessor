# Lab 7

Visit [site](https://8085emu.github.io/) for microprocessor 8085 toolkit simulator and run as instructions given below or refer to [report](../../report.pdf) for more details.

## Task

Write a program to perform the following operations:

(i) Add two 8-bit numbers (with carry).

(ii) Subtract two 8-bit numbers (with borrow).

## Code

For both tasks, code is available in [Lab 03](lab-03.asm).

## Instructions (matching code)

For task (i):
1. Visit [site](https://8085emu.github.io/) or any 8085 toolkit simulator.
2. Upload the code or run manually to set the code in memory:
    - Press `RESET` button to reset the memory.
    - Press `SET` button to set the memory.
    - Enter memory address **0022**.
    - Press `INR` button.
    - Enter data **3E**.
    - Press `INR` button.
    - Enter data **11**.
    - Press `INR` button.
    - Enter data **06**.
    - Press `INR` button.
    - Enter data **13**.
    - Press `INR` button.
    - Enter data **80**.
    - Press `INR` button.
    - Enter data **32**.
    - Press `INR` button.
    - Enter data **04**.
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
    - Enter data **03**.
    - Press `INR` button.
    - Enter data **00**.
    - Press `INR` button.
    - Enter data **AF**.
    - Press `INR` button.
    - Enter data **47**.
    - Press `INR` button.
    - Enter data **76**.
    - Press `INR` button.
3. Run the code:
    - Press `GO` button.
    - Enter memory address **0022**.
    - Press `EXEC` button to run whole code or `STEP` button to run one instruction at a time.
4. Check the output:
    - Press `SET` button to set the memory.
    - Enter memory address **0003**.
    - Press `INR` button. The opcode section shows **carry value** (00H = no carry, 01H = carry).
    - Press `INR` button. The opcode section shows **low byte of result** at 0004H.

For task (ii):
1. Visit [site](https://8085emu.github.io/) or any 8085 toolkit simulator.
2. Upload the code or run manually to set the code in memory:
    - Press `RESET` button to reset the memory.
    - Press `SET` button to set the memory.
    - Enter memory address **0032**.
    - Press `INR` button.
    - Enter data **3E**.
    - Press `INR` button.
    - Enter data **17**.
    - Press `INR` button.
    - Enter data **06**.
    - Press `INR` button.
    - Enter data **02**.
    - Press `INR` button.
    - Enter data **90**.
    - Press `INR` button.
    - Enter data **32**.
    - Press `INR` button.
    - Enter data **06**.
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
    - Enter data **05**.
    - Press `INR` button.
    - Enter data **00**.
    - Press `INR` button.
    - Enter data **AF**.
    - Press `INR` button.
    - Enter data **47**.
    - Press `INR` button.
    - Enter data **76**.
    - Press `INR` button.
3. Run the code:
    - Press `GO` button.
    - Enter memory address **0032**.
    - Press `EXEC` button to run whole code or `STEP` button to run one instruction at a time.
4. Check the output:
    - Press `SET` button to set the memory.
    - Enter memory address **0005**.
    - Press `INR` button. The opcode section shows **borrow flag** (00H = no borrow, FFH = borrow).
    - Press `INR` button. The opcode section shows **low byte of result** at 0006H.
