//
//  DietaryRestrictionView.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-01.
//

import SwiftUI

struct DietaryRestrictionView: View {
    @Binding var selectedDiet: Set<String>
    @Binding var selectedIntolerance: Set<String>
    var body: some View {
        ScrollView {
            VStack {
                DietCard(selectedDiet: $selectedDiet)
                IntoleranceCard(selectedIntolerance: $selectedIntolerance)

            }
        }
    }
}

