import SwiftUI

#if os(iOS)
struct SocialView: View {
    @EnvironmentObject var socialVM: SocialViewModel
    @State private var selectedTab: SocialTab = .rooms
    
    enum SocialTab {
        case rooms, buddies, posts
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                if socialVM.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                } else {
                    Picker("分类", selection: $selectedTab) {
                        Text("学习室").tag(SocialTab.rooms)
                        Text("学习伙伴").tag(SocialTab.buddies)
                        Text("社区").tag(SocialTab.posts)
                    }
                    .pickerStyle(.segmented)
                    .padding()
                    
                    TabView(selection: $selectedTab) {
                        RoomsListView(hub: socialVM.hub)
                            .tag(SocialTab.rooms)
                        
                        BuddiesListView(hub: socialVM.hub)
                            .tag(SocialTab.buddies)
                        
                        PostsListView(hub: socialVM.hub)
                            .tag(SocialTab.posts)
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))
                }
            }
            .navigationTitle("社交")
            .navigationBarTitleDisplayMode(.inline)
        }
        .onAppear {
            socialVM.loadHub()
        }
    }
}

struct RoomsListView: View {
    let hub: SocialHub?
    
    var body: some View {
        List {
            if let rooms = hub?.rooms, !rooms.isEmpty {
                ForEach(rooms) { room in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(room.name)
                                    .font(.headline)
                                Text(room.description ?? "")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                    .lineLimit(1)
                            }
                            Spacer()
                            VStack(alignment: .trailing, spacing: 4) {
                                Text("成员")
                                    .font(.caption2)
                                    .foregroundColor(.gray)
                                Text("\(room.currentMembers)/\(room.maxMembers)")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                            }
                        }
                        
                        HStack(spacing: 8) {
                            ForEach(room.tags.prefix(2), id: \.self) { tag in
                                Text(tag)
                                    .font(.caption2)
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(Color.blue.opacity(0.1))
                                    .cornerRadius(4)
                            }
                            Spacer()
                            Button(action: {}) {
                                Text("加入")
                                    .font(.caption)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 4)
                                    .background(Color.blue)
                                    .foregroundColor(.white)
                                    .cornerRadius(4)
                            }
                        }
                    }
                    .padding(.vertical, 4)
                }
            } else {
                Text("暂无学习室")
                    .foregroundColor(.gray)
            }
        }
    }
}

struct BuddiesListView: View {
    let hub: SocialHub?
    
    var body: some View {
        List {
            if let buddies = hub?.buddies, !buddies.isEmpty {
                ForEach(buddies) { buddy in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(buddy.name)
                                    .font(.headline)
                                if let bio = buddy.bio {
                                    Text(bio)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                        .lineLimit(1)
                                }
                            }
                            Spacer()
                        }
                        
                        HStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("总时长")
                                    .font(.caption2)
                                    .foregroundColor(.gray)
                                Text("\(buddy.totalHours)h")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                            }
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text("连续天数")
                                    .font(.caption2)
                                    .foregroundColor(.gray)
                                Text("\(buddy.streak)天")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                            }
                            
                            Spacer()
                            
                            Button(action: {}) {
                                Text("关注")
                                    .font(.caption)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 4)
                                    .background(Color.green)
                                    .foregroundColor(.white)
                                    .cornerRadius(4)
                            }
                        }
                    }
                    .padding(.vertical, 4)
                }
            } else {
                Text("暂无学习伙伴")
                    .foregroundColor(.gray)
            }
        }
    }
}

struct PostsListView: View {
    let hub: SocialHub?
    
    var body: some View {
        List {
            if let posts = hub?.posts, !posts.isEmpty {
                ForEach(posts) { post in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(post.author)
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                Text(post.content)
                                    .font(.body)
                                    .lineLimit(3)
                            }
                            Spacer()
                        }
                        
                        HStack(spacing: 16) {
                            Label("\(post.likes)", systemImage: "heart.fill")
                                .font(.caption2)
                            Label("\(post.comments)", systemImage: "bubble.right.fill")
                                .font(.caption2)
                            Label("\(post.shares)", systemImage: "square.and.arrow.up.fill")
                                .font(.caption2)
                            Spacer()
                        }
                        .foregroundColor(.gray)
                    }
                    .padding(.vertical, 4)
                }
            } else {
                Text("暂无内容")
                    .foregroundColor(.gray)
            }
        }
    }
}

#endif

#if DEBUG && os(iOS)
struct SocialView_Previews: PreviewProvider {
    static var previews: some View {
        SocialView()
            .environmentObject(ServiceContainer.shared.socialViewModel)
    }
}
#endif
