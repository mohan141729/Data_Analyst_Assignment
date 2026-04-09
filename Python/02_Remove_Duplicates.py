def remove_dup(text):
    res = ""
    for c in text:
        if c not in res:
            res = res + c
    return res

user_text = input("Enter a string: ")
print("Unique string: " + remove_dup(user_text))
