def convert(m):
    hours = m // 60
    minutes = m % 60
    if hours == 0:
        return str(minutes) + " minutes"
    elif hours == 1:
        return str(hours) + " hr " + str(minutes) + " minutes"
    else:
        return str(hours) + " hrs " + str(minutes) + " minutes"

user_val = input("Enter minutes: ")
m = int(user_val)
print("Result: " + convert(m))
