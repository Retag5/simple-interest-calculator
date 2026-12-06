def simple_interest(p, r, t):
    return (p * r * t) / 100

principal = float(input("Enter principal amount: "))
rate = float(input("Enter annual interest rate (%): "))
time = float(input("Enter time (years): "))

if principal <= 0 or rate <= 0 or time <= 0:
    print("Please enter positive numbers only.")
else:
    si = simple_interest(principal, rate, time)
    print(f"Simple Interest: {si:.2f}")
    print(f"Total Amount: {principal + si:.2f}")
