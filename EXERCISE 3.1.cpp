#include <iostream>
using namespace std;

int main() {
    int litres;
    cout << "Enter quantity of grains in litres: ";
    cin >> litres;

    int containers = litres / 20;
    int remainder = litres % 20;

    cout << "Number of 20L containers: " << containers << endl;
    cout << "Remaining litres: " << remainder << endl;
    return 0;
}