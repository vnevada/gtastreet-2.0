const config = {
   background: {
      isVideo: true,
      video: 'https://r2.fivemanage.com/UK3dySIQzwpDMQ4ttb48I/GTA-Street-NoelSeason.webm',
      images: [
         'assets/images/background.png',
         'assets/images/background-2.png',
         'assets/images/background-3.png',
         'assets/images/background-4.png',
      ],
   },
   header: {
      logo: 'assets/images/logo.png',
      titles: {
         main: {
            text: 'GTA STREET - HEAVY ROLEPLAY',
            color: '#FFFFFF',
         },
         subtitle: {
            text: 'Born in the chaos. Raised in the gang',
            color: '#DADADA',
         },
      }
   },
   musics: [
      {
         name: 'Christmas Time',
         artist: '',
         url: 'assets/musics/christmas/Christmas.mp3',
         image: 'assets/musics/christmas/dognoel.png',
      },
   ],
   updates: [
      {
         title: 'Server Update 2.0.10',
         date: '22 Tháng 11 2025',
         description: 'Thêm công việc Giao Hàng, Điện Lực và Gruppe6. Trung tâm tuyển dụng Job Center hoạt động, mở doanh nghiệp Casino, Carwash và Nhà Hàng. Điều chỉnh dòng tiền để tránh lạm phát, xây dựng nền RP ổn định cho người chơi'
      },
      {
         title: 'Server Update 2.0.11',
         date: '23 Tháng 11 2025',
         description: 'Bổ sung đồng phục và phương tiện Gruppe6, cải thiện recoil vũ khí, cập nhật hệ thống EMS mới, tối ưu xe PD để bám sát RP thực tế. Trải nghiệm thành phố trở nên rõ nét hơn với vai trò nghề nghiệp sâu hơn.'
      },
      {
         title: 'Server Update 1.4.0',
         date: '24 May 2025',
         description: 'Tối ưu màn hình tải, cải thiện UI, loại bỏ icon lỗi, nâng FPS trong quá trình vào thành phố. Chuẩn bị cho bản mở rộng RP sắp tới.'
      }

   ],
   rules: [
      {
         title: 'Metagaming (MG)',
         description: 'Không được dùng thông tin ngoài game để áp dụng vào trong game. Nhân vật chỉ biết những gì họ thấy, nghe và trải nghiệm trong game.'
      },
      {
         title: 'Deathmatch (DM)',
         description: 'Không tấn công hoặc giết người chơi khác khi không có lý do RP hợp lý.'
      },
      {
         title: 'Powergaming (PG)',
         description: 'Thực hiện hành động phi thực tế, những hành động mà ngoài đời không thể làm được.'
      },
      {
         title: 'IC',
         description: 'IC là tất cả những gì diễn ra trong thế giới roleplay. Nhân vật của bạn chỉ được hành động, suy nghĩ và nói chuyện dựa trên tính cách, kiến thức, hoàn cảnh và trải nghiệm mà nhân vật đã có trong game.'
      },
      {
         title: 'OOC',
         description: 'OOC là những thông tin và giao tiếp nằm ngoài bối cảnh roleplay. OOC không được xen vào IC và không được dùng để ảnh hưởng hành động trong game. OOC chỉ được sử dụng khi cần thiết như hỏi luật, báo lỗi, vấn đề kỹ thuật hoặc trao đổi khẩn cấp. Cấm dùng OOC để cãi nhau, đe dọa, công kích cá nhân hoặc phá vỡ bối cảnh RP. Khi RP, người chơi phải giữ IC và không trộn lẫn OOC vào đối thoại hoặc hành động.'
      }
   ],
   keyboards: [
      { key: 'F1', text: 'Mở điện thoại' },
      { key: 'F2', text: 'Mở túi đồ'   },
      { key: 'F4', text: 'Bảng emote'   },
      { key: 'F5', text: 'Bảng thao tác nhanh'},
      { key: 'F9', text: 'Guidebook'},
      { key: 'F11', text: 'Chỉnh khoảng cách của giọng nói'}

   ],
   // categories: [
   //    {
   //       name: 'featured',
   //       label: 'Featured',
   //       icon: 'star'
   //    },
   //    {
   //       name: 'male',
   //       label: 'Male',
   //       icon: 'mars'
   //    },
   //    {
   //       name: 'female',
   //       label: 'Female',
   //       icon: 'venus'
   //    },
   //    {
   //       name: 'factions',
   //       label: 'Factions',
   //       icon: 'users'
   //    },
   //    {
   //       name: 'ems',
   //       label: 'EMS',
   //       icon: 'star-of-life'
   //    },
   //    {
   //       name: 'police',
   //       label: 'LSPD',
   //       icon: 'handcuffs'
   //    }
   // ],
   // stories: [
   //    {
   //       image: 'assets/images/storie.png',
   //       category: ['featured', 'male', 'police'],
   //       name: 'Vezir Oni',
   //       description: 'Vezir Oni has been a dedicated officer in the Los Angeles Police Department for many years. Growing up in the heart of the city, he faced numerous challenges that shaped his sense of justice from an early age. Known for his strategic mind and unwavering discipline, Vezir approaches investigations with a calculated precision, often staying several steps ahead of those he pursues. Throughout his career, he has solved high-profile cases and earned the respect of both colleagues and superiors. Outside of work, Vezir enjoys restoring classic cars and taking long walks to clear his mind. His personality is defined by a strong sense of duty and integrity, making him both approachable and uncompromising when it comes to enforcing the law.',
   //       birthday: '03 September 2025',
   //       gender: 'Male',
   //       job: 'Police Officer',
   //       nationality: 'American',
   //    },
   //    {
   //       image: 'assets/images/storie-2.png',
   //       category: ['male', 'factions'],
   //       name: 'Adez Soyhan',
   //       description: 'Adez Soyhan is a rising star in the police force, known for his sharp intellect and analytical skills. He spent his childhood in a small town outside the city, which instilled in him a deep sense of community and empathy. Adez is highly committed to his work and has quickly earned a reputation as a reliable and courageous officer. He is not afraid to take calculated risks when necessary, always prioritizing responsibility and safety. In his free time, Adez enjoys playing chess and reading classic detective stories, which further enhance his strategic thinking. His colleagues often admire his balance of intelligence, bravery, and compassion.',
   //       birthday: '03 September 2025',
   //       gender: 'Male',
   //       job: 'Police Officer',
   //       nationality: 'American',
   //    },
   //    {
   //       image: 'assets/images/storie-3.png',
   //       category: ['featured', 'male', 'ems'],
   //       name: 'Tim Bradford',
   //       description: 'Tim Bradford is a fearless paramedic, dedicated to saving lives in high-pressure situations. From a young age, he felt a calling to help others and volunteered in first aid programs throughout his teenage years. Tim is known for his calm demeanor under stress, making split-second decisions that often mean the difference between life and death. Working alongside his ambulance team, he responds to emergencies with precision and care, always maintaining a human touch even in chaotic circumstances. Outside of work, Tim enjoys nature hikes, photography, and participating in community health initiatives. His personal philosophy is simple yet profound: the life of a person always comes first.',
   //       birthday: '03 September 2025',
   //       gender: 'Male',
   //       job: 'Police Officer',
   //       nationality: 'American',
   //    }
   // ],
   credits: [
      {
         header: {
            text: 'Founder',
         },
         members: [
            {
               name: 'brianz aka prime',
            },
            {
               name: 'jonhien',
            }
         ]
      },
      {
         header: {
            text: 'Developer',
         },
         members: [
            {
               name: 'Cloud',
            },
            {
               name: 'duck',
            },
            {
               name: 'hoangtrankhanh',
            },
            {
               name: 'lavie',
            },
            {
               name: 'qiensovip',
            },
            {
               name: 'tomhuynh',
            }
         ]
      },
      {
         header: {
            text: 'Manager & admin',
         },
         members: [
            {
               name: 'bacxiu',
            },
            {
               name: 'k1ta',
            },
            {
               name: 'madness',
            },
            {
               name: 'micheal',
            },
            {
               name: 'micheal',
            },
            {
               name: 'I3iu7y',
            },
            {
               name: 'Derek',
            }

         ]
      }
   ]
}

export default config;