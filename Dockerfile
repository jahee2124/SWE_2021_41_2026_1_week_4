FROM ubuntu:latest

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
    seen = set()\n\
    while n != 1 and n not in seen:\n\
        seen.add(n)\n\
        n = sum(int(digit)**2 for digit in str(n))\n\
    return n == 1\n\
\n\
print(isHappy(19))\n\
print(isHappy(2))\
"]