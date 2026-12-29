# %%
# Zadanie 1
imię = "Jan";
wiek = 25;
wzrost = 1.81;

print(imię)
print(wiek)
print(wzrost)
# %%

# Zadanie 2

print(type(imię))
print(type(wiek))
print(type(wzrost))

# %%
# Zadanie 3
aktywny = True
liczba_dzieci = 0

print(aktywny, type(aktywny))
print(liczba_dzieci, type(liczba_dzieci))
# %%
# Zadanie 4

a = 17
b = 5
print(a + b)
print(a - b)
print(a * b)
print(a / b)
print(a // b)
print(a % b)
print(a ** b)

# %%
# Zadanie 5

minuty = 200
godzin = minuty // 60
minut = minuty % 60
print(f"{minuty} minut to {godzin} godziny i {minut} minut")
# %%
# Zadanie 6

sztuk = 47
pakowane = 8
ilosc_kartonow = sztuk // pakowane
luzem = sztuk % pakowane

print(f"Liczba pelnych kartonow {ilosc_kartonow}, {luzem} sztuk luzem")
# %%

# Zadanie 7
from decimal import Decimal

print(0.1 + 0.2)
print(Decimal('0.1') + Decimal('0.2'))
# %%

# Zadanie 8
cena_produktu = Decimal("19.99")
koszt_trzech_sztuk = cena_produktu * 3
print(koszt_trzech_sztuk)
# %%
# Zadanie 9
produkt_cena = Decimal("120.00")
rabat = Decimal("25")

cena_po_rabacie = Decimal(produkt_cena - rabat)

print(cena_po_rabacie)
# %%

# Zadanie 10

imie = "Jakub"
print("Cześć, " + imie + "!")


# %%
# Zadanie 11
wiek = 20
print(f"{imie} ma {wiek} lat")

# %%
# Zadanie 12
a = 12
b = 7
print(a > b)
print(a == b)
print(a != b)
# %%
# Zadanie 13

haslo = "admin123"
print(haslo == "admin")
# %%
# Zadanie 14
imie_uzytkownika = input("Podaj swoje imie")
print(f"Cześć {imie_uzytkownika}")
# %%

# Zadanie 15
rok_urodzenia = int(input("Podaj swoj rok urodzenia"))
print(f" W tym roku konczysz {2026 - rok_urodzenia} lat")

# %%
# Zadanie 16
liczba = "5"
print(int(liczba) + 2)
# blad sie pojawil bo dodawalismy typ str do typu int co powodowalo blad
# %%
# Zadanie 17
wiek = 30
print(wiek)
# python rozronia wielkosc liter a wiec zmienna Wiek a wiek to 2 calkiem rozne zmienne w tym przypadku wiek nie bylo zdefiniowane
# %%
# Zadanie 18

cena_jednego_produktu = Decimal(input("Podaj cene jednego produktu"))
ilosc_sztuk = int(input("Podaj liczbe sztuk"))
print(f"Do zaplaty: {cena_jednego_produktu * ilosc_sztuk} zł")
# %%
# Zadanie 19
cena_jednego_produktu = Decimal(input("Podaj cene jednego produktu"))
kwota_rabatu = Decimal(input("Podaj kwote rabatu"))
ilosc_sztuk = int(input("Podaj liczbe sztuk"))
laczna_cena = cena_jednego_produktu * ilosc_sztuk
kwota_przed_rabatem = laczna_cena
kwota_po_rabacie = laczna_cena - kwota_rabatu
print(f"Kwota przed rabatem {kwota_przed_rabatem}")
print(f"Kwota po rabacie {kwota_po_rabacie}")

# %%

# Zadanie 20
liczba_sekund = (int(input("Podaj liczbe sekund")))
sekundy = liczba_sekund % 60
liczba_minut = (liczba_sekund // 60) % 60 
godziny = liczba_sekund // 3600
print(f"{godziny} godzin, {liczba_minut} minut, {sekundy} sekund")

# %%
# Zadanie 21

pierwsza_liczba_calkowita = int(input("Podaj pierwsza liczbe calkowita"))
druga_liczba_calkowita = int(input("Podaj pierwsza liczbe calkowita"))
print(pierwsza_liczba_calkowita + druga_liczba_calkowita)
print(pierwsza_liczba_calkowita > druga_liczba_calkowita)
print(pierwsza_liczba_calkowita == druga_liczba_calkowita)
# %%
