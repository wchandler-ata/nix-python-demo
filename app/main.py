# simple calculator functions

def add(a: float, b: float) -> float:
    return a + b


def subtract(a: float, b: float) -> float:
    return a - b


def multiply(a: float, b: float) -> float:
    return a * b


def divide(a: float, b: float) -> float:
    if b == 0:
        raise ValueError("Cannot divide by zero")
    return a / b


def main():
    print("=" * 50)
    print(" Simple Calculator ")
    print("=" * 50)
    print(f"  add(3, 4)       = {add(3, 4)}")
    print(f"  subtract(10, 3) = {subtract(10, 3)}")
    print(f"  multiply(6, 7)  = {multiply(6, 7)}")
    print(f"  divide(15, 3)   = {divide(15, 3)}")

if __name__ == "__main__":
    main()
