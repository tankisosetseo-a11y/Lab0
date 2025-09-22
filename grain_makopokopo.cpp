#include <iostream>
#include <iomanip>
using namespace std;

int main() {
    double litres;
    cout << "How many litres are to be matched? ";
    cin >> litres;

    double makopokopo = litres / 20.0;

    cout << fixed << setprecision(2);
    cout << litres << " litres -> " << makopokopo << " makopokopo" << endl;

    return 0;
}
