#include <iostream>
using namespace std;

int main() {
    int cattle;
    cout << "Enter number of cattle for bohali: ";
    cin >> cattle;

    if (cattle < 10)
        cout << "Not enough for bohali" << endl;
    else if (cattle >= 10 && cattle <= 20)
        cout << "Small herd" << endl;
    else // cattle > 20
        cout << "Wealthy cattle owner" << endl;

    return 0;
}
