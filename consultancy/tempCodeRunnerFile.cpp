#include <iostream>
#include <vector>
#include <algorithm>

using namespace std;

// Structure to represent a region
struct Region {
  string name;
  vector<int> needs; // Vector of importance for each supply type (food, water, etc.)
};

// Structure to represent a supply type
struct Supply {
  string name;
  int available; // Total units available
};

// Function to calculate the total impact for a single region with given supplies
int calculateImpact(const Region& region, const vector<int>& supplies) {
  int impact = 0;
  for (int i = 0; i < region.needs.size(); ++i) {
    impact += min(region.needs[i], supplies[i]);
  }
  return impact;
}

// Function to perform a recursive search for optimal allocation (brute force approach)
// (Note: This approach is inefficient for large datasets. Consider using dynamic programming for better performance)
int findOptimalAllocationRecursive(const vector<Region>& regions, const vector<Supply>& supplies,
                                    vector<int>& currentAllocation, int currentRegion, int totalImpact) {
  if (currentRegion == regions.size()) {
    return totalImpact;
  }

  int maxImpact = totalImpact;
  for (int i = 0; i <= supplies[0].available; ++i) {
    vector<int> newAllocation(currentAllocation);
    newAllocation[0] = i; // Allocate current supply for the first type
    for (int j = 1; j < supplies.size(); ++j) {
      int remaining = supplies[j].available - currentAllocation[j];
      newAllocation[j] = min(remaining, regions[currentRegion].needs[j - 1]);
    }
    int impact = calculateImpact(regions[currentRegion], newAllocation) +
                 findOptimalAllocationRecursive(regions, supplies, newAllocation, currentRegion + 1, totalImpact);
    maxImpact = max(maxImpact, impact);
  }
  return maxImpact;
}

int main() {
  // Define regions and their needs
  vector<Region> regions = {
      {"Region A", {30, 20, 10, 15, 5}},
      {"Region B", {20, 15, 15, 10, 10}},
  };

  // Define supplies and available quantities
  vector<Supply> supplies = {
      {"Food", 50},
      {"Water", 40},
      {"Medical", 25},
      {"Shelter", 35},
      {"Clothing", 20},
  };

  // Initial allocation (all 0)
  vector<int> currentAllocation(supplies.size(), 0);

  // Find optimal allocation using a recursive search (replace with dynamic programming for better performance)
  int optimalImpact = findOptimalAllocationRecursive(regions, supplies, currentAllocation, 0, 0);

  cout << "Optimal Impact: " << optimalImpact << endl;

  // Print the allocation details (modify as needed)
  for (int i = 0; i < regions.size(); ++i) {
    cout << "Region " << regions[i].name << ":" << endl;
    for (int j = 0; j < supplies.size(); ++j) {
      cout << supplies[j].name << ": " << currentAllocation[j] << endl;
    }
  }

  return 0;
}

