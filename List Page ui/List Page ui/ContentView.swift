//
//  ContentView.swift
//  List Page ui
//
//  Created by next on 17/02/26.
//

import SwiftUI

// MARK: - Model
enum ActionType {
    case join
    case giveFeedback
    case feedbackSubmitted
    case none
}

struct HistoryItem: Identifiable {
    let id = UUID()
    let name: String
    let image: String
    let date: String
    let subject: String
    let status: Status
    let action: ActionType
}


enum Status {
    case pending
    case completed
    case missed
    case cancelled
}


// MARK: - Main View
struct HistoryView: View {
    
    let items: [HistoryItem] = [
        HistoryItem(name: "Srinivas Reddy V",
                    image: "Pics 1",
                    date: "Feb 4, 9:00 AM - 9:30 AM",
                    subject: "Core Java",
                    status: .pending,
                    action: .join),
        
        HistoryItem(name: "Naveen Kumar Poolambefi",
                    image: "Pics 2",
                    date: "Mar 12, 9:00 AM - 9:30 AM",
                    subject: "Web Architecture",
                    status: .pending,
                    action: .none),
        
        HistoryItem(name: "Sankara Rao Gone",
                    image: "Pics 3",
                    date: "Jan 12, 9:00 AM - 9:30 AM",
                    subject: "Business Operations",
                    status: .completed,
                    action: .feedbackSubmitted),
        HistoryItem(name: "Maria Garcia",
                    image: "Pics 4",
                    date: "Jan 12, 9:00 AM - 9:30 AM",
                    subject: "Web Architecture",
                    status: .completed, action: .giveFeedback),
        
        HistoryItem(name: "James Vison",
                    image: "Pics 5",
                    date: "Mar 12, 9:00 AM - 9:30 AM",
                    subject: "UI and UX Course",
                    status: .missed,
                    action: .none),
        
        HistoryItem(name: "David Chen",
                    image: "Pics 6",
                    date: "Mar 12, 9:00 AM - 9:30 AM",
                    subject: "UI and UX Course",
                    status: .cancelled,
                    action: .none),
        
        HistoryItem(name: "Sankara Rao Gone",
                    image: "Pics 3",
                    date: "Jan 12, 9:00 AM - 9:30 AM",
                    subject: "Business Operations",
                    status: .completed,
                    action: .feedbackSubmitted),
        
        HistoryItem(name: "Maria Garcia",
                    image: "Pics 4",
                    date: "Jan 12, 9:00 AM - 9:30 AM",
                    subject: "Web Architecture",
                    status: .pending,
                    action: .none)
    ]
    
    var body: some View {
        
        VStack(spacing: 0) {
            customNavigationBar
            topToolbar
            
            ScrollView {
                LazyVStack(spacing: 8) {
                    ForEach(items) { item in
                        HistoryCard(item: item)
                    }
                }
                .padding(.horizontal, 12)
                .padding(.top, 12)
                .padding(.bottom, 20)
            }
        }
        .background(Color(hex: "#F5F7F8"))
        .ignoresSafeArea(edges: .top)
    }
}

extension HistoryView {
    var customNavigationBar: some View {
        VStack(spacing: 0) {
            
            HStack {
                
                Button(action: {
                    // back action
                }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.black)
                }
                
                Text("History")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.black)
                
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.top, 60)
            .padding(.bottom, 12)
            .background(Color(hex: "#FFFFFF"))
            
            Divider()
                .background(Color(hex: "#E5E7EB"))
        }
    }
    
    var topToolbar: some View {
        HStack {
            Text("All (22)")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(Color(hex: "#646464"))
            
            Spacer()
            
            Button(action: {
                print("Filter tapped")
            }) {
                HStack(spacing: 6) {
                    Image(systemName: "slider.horizontal.3")
                    Text("Filters")
                    Image("Image")
                }
                .foregroundColor(Color(hex: "#30558E"))
                
                .font(.system(size: 13, weight: .medium))
                .padding(.horizontal, 4)
                .padding(.vertical, 3)
                .background(Color.white)
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color(hex: "#D0DBE8"), lineWidth: 1)
                )
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 12)
        .background(Color(hex: "#FFFFFF"))
    }
}

struct HistoryCard: View {
    
    let item: HistoryItem
    
    var body: some View {
        
        ZStack(alignment: .topTrailing) {
            
            VStack(alignment: .leading, spacing: 10) {
                
                HStack(alignment: .top, spacing: 12) {
                    
                    Image(item.image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 48, height: 48)
                        .clipShape(Circle())
                    
                    VStack(alignment: .leading, spacing: 6) {
                        
                        Text(item.name)
                            .font(.system(size: 14, weight: .medium))
                        
                        HStack(spacing: 6) {
                            Image("Path 3")
                            Text(item.date)
                                .font(.system(size: 13))
                        }
                        .foregroundColor(Color(hex: "#3C5777"))
                        
                        HStack(spacing: 6) {
                            Image("Path 86918")
                                .renderingMode(.template)
                                .foregroundColor(Color(hex: "#3B5777"))
                            Text(item.subject)
                                .font(.system(size: 13))
                        }
                        .foregroundColor(Color(hex: "#3C5777"))
                        
                        bottomAction
                            .padding(.top, 6)
                    }
                    
                    Spacer()
                }
            }
            .padding(12)
            .background(Color.white)
            .cornerRadius(12)
            
            statusBadge
                .padding(.top, 12)
                .padding(.trailing, 12)
        }
    }
}
extension HistoryCard {
    
    var statusBadge: some View {
        
        return Text(statusConfig.text)
            .font(.system(size: 12, weight: .medium))
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .foregroundColor(statusConfig.textColor)
            .background(statusConfig.backgroundColor)
            .clipShape(Capsule())
    }
    
    var statusConfig: (text: String, textColor: Color, backgroundColor: Color) {
        switch item.status {
        case .pending:
            return ("Pending",
                    Color(hex: "#FA9821"),
                    Color(hex: "#FFEAE2"))
            
        case .completed:
            return ("Completed",
                    Color(hex: "#369840"),
                    Color(hex: "#E1F0E3"))
            
        case .missed:
            return ("Missed",
                    Color(hex: "#707070"),
                    Color(hex: "#EFF3F7"))
            
        case .cancelled:
            return ("Canceled",
                    Color(hex: "#EF4444"),
                    Color(hex: "#FEF2F2"))
        }
    }
}


extension HistoryCard {
    
    @ViewBuilder
    var bottomAction: some View {
        
        switch item.action {
            
        case .join:
            Button(action: {}) {
                Image("Path 82803")
                Text("Join")
                    .font(.system(size: 12, weight: .semibold))
            }
            .foregroundColor(Color(hex: "#FFFFFF"))
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .background(Color(hex: "#30558E"))
            .cornerRadius(18)
            
            
        case .giveFeedback:
            Button(action: {}) {
                Image("Path 161052")
                Text("Give Feedback")
                    .font(.system(size: 12, weight: .medium))
            }
            .foregroundColor(Color(hex: "#1E7BEA"))
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(
                RoundedRectangle(cornerRadius: 18)
                    .fill(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(Color(hex: "#1E7BEA"), lineWidth: 1)
                    )
            )
            
        case .feedbackSubmitted:
            HStack{ Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(Color(hex: "#369840"))
                Text("Feedback Sent")
                    .foregroundColor(Color(hex: "#3C5777"))
            }
            .font(.system(size: 12, weight: .regular))
            
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color(hex: "#F2F3F3"))
            .cornerRadius(24)
            
        case .none:
            EmptyView()
        }
    }
}

extension Color {
    
    init(hex: String, opacity: Double = 1.0) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        
        let r, g, b: UInt64
        
        switch hex.count {
        case 6: // RGB (24-bit)
            (r, g, b) = (
                (int >> 16) & 0xFF,
                (int >> 8) & 0xFF,
                int & 0xFF
            )
        default:
            (r, g, b) = (0, 0, 0)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: opacity
        )
    }
}


struct HistoryView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            HistoryView()
        }
    }
}
