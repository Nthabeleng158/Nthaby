#include <iostream>
using namespace std;

int main() {
    int height;
    cout << "Enter height of hat: ";
    cin >> height;

    for (int i = 1; i <= height; i++) {
        // Print spaces (for centering)
        for (int j = 0; j < height - i; j++) {
            cout << " ";
        }
        // Print stars
        for (int k = 0; k < (2 * i - 1); k++) {
            cout << "*";
        }
        cout << endl;
    }

    return 0;
}