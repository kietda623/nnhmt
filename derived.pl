:- encoding(utf8).

% Thay một mục từ bằng mục từ khác cùng lớp.
derived('s01_subst', 's01', subst, ['hoa', 'đang', 'mỉm cười'],
    [s(np(pn('hoa')), vp(advp(adv('đang')), v('mỉm cười')))]).

derived('s03_subst', 's03', subst, ['lan', 'đang', 'đọc', 'tạp chí'],
    [s(np(pn('lan')), vp(advp(adv('đang')), v('đọc'), np(n('tạp chí'))))]).

derived('s20_subst', 's20', subst, ['nam', 'chưa', 'mượn', 'tờ', 'báo'],
    [s(np(pn('nam')), vp(neg('chưa'), v('mượn'), np(un('tờ'), n('báo'))))]).

% Thêm phủ định ngay trước động từ đứng đầu VP.
derived('s04_neg', 's04', neg, ['minh', 'chưa', 'mượn', 'hai', 'cuốn', 'sách', 'mới'],
    [s(np(pn('minh')),
       vp(neg('chưa'), v('mượn'),
          np(det(cd('hai')), np(np(un('cuốn'), n('sách')), adjp(adj('mới'))))))]).

derived('s17_neg', 's17', neg, ['sinh viên', 'này', 'không', 'mượn', 'một', 'cuốn', 'sách'],
    [s(np(n('sinh viên'), dem('này')),
       vp(neg('không'), v('mượn'), np(det(cd('một')), np(un('cuốn'), n('sách')))))]).

derived('s19_neg', 's19', neg, ['tuần trước', ',', 'minh', 'chưa', 'trả', 'tạp chí'],
    [s(advp_time('tuần trước'), ',', np(pn('minh')),
       vp(neg('chưa'), v('trả'), np(n('tạp chí'))))]).

% Thêm trạng ngữ thời gian và dấu phẩy ở đầu câu.
derived('s01_time', 's01', time, ['sáng nay', ',', 'lan', 'đang', 'mỉm cười'],
    [s(advp_time('sáng nay'), ',', np(pn('lan')),
       vp(advp(adv('đang')), v('mỉm cười')))]).

derived('s02_time', 's02', time, ['hôm nay', ',', 'các', 'sinh viên', 'đang', 'làm', 'bài'],
    [s(advp_time('hôm nay'), ',', np(det('các'), np(n('sinh viên'))),
       vp(advp(adv('đang')), v('làm'), np(n('bài'))))]).

derived('s13_time', 's13', time, ['tối qua', ',', 'lan', 'không', 'đọc', 'sách'],
    [s(advp_time('tối qua'), ',', np(pn('lan')),
       vp(neg('không'), v('đọc'), np(n('sách'))))]).

% Thêm PP cuối câu. Hai cây lần lượt gắn PP vào VP và vào S.
derived('s01_loc', 's01', loc, ['lan', 'đang', 'mỉm cười', 'ở', 'lớp'],
    [s(np(pn('lan')), vp(advp(adv('đang')), v('mỉm cười'), pp(p('ở'), np(n('lớp'))))),
     s(np(pn('lan')), vp(advp(adv('đang')), v('mỉm cười')), pp(p('ở'), np(n('lớp'))))]).

derived('s05_loc', 's05', loc, ['hoa', 'đã', 'trả', 'sách', 'tại', 'thư viện'],
    [s(np(pn('hoa')), vp(advp(adv('đã')), v('trả'), np(n('sách')),
                        pp(p('tại'), np(n('thư viện'))))),
     s(np(pn('hoa')), vp(advp(adv('đã')), v('trả'), np(n('sách'))),
       pp(p('tại'), np(n('thư viện'))))]).

derived('s16_loc', 's16', loc, ['hôm nay', ',', 'nam', 'nghỉ', 'ở', 'nhà'],
    [s(advp_time('hôm nay'), ',', np(pn('nam')),
       vp(v('nghỉ'), pp(p('ở'), np(n('nhà'))))),
     s(advp_time('hôm nay'), ',', np(pn('nam')), vp(v('nghỉ')), pp(p('ở'), np(n('nhà'))))]).

% Thêm chỉ định từ vào NP tân ngữ.
derived('s03_dem', 's03', dem, ['lan', 'đang', 'đọc', 'sách', 'này'],
    [s(np(pn('lan')), vp(advp(adv('đang')), v('đọc'), np(n('sách'), dem('này'))))]).

derived('s14_dem', 's14', dem, ['minh', 'chưa', 'trả', 'sách', 'đó'],
    [s(np(pn('minh')), vp(neg('chưa'), v('trả'), np(n('sách'), dem('đó'))))]).

derived('s20_dem', 's20', dem, ['nam', 'không', 'mượn', 'tờ', 'báo', 'này'],
    [s(np(pn('nam')),
       vp(neg('không'), v('mượn'), np(np(un('tờ'), n('báo')), dem('này'))))]).

% Thêm cụm tính từ vào NP tân ngữ.
derived('s09_adjp', 's09', adjp, ['sáng nay', ',', 'nam', 'học', 'bài', 'khó', 'ở', 'thư viện'],
    [s(advp_time('sáng nay'), ',', np(pn('nam')),
       vp(v('học'), np(n('bài'), adjp(adj('khó'))), pp(p('ở'), np(n('thư viện'))))),
     s(advp_time('sáng nay'), ',', np(pn('nam')),
       vp(v('học'), np(n('bài'), adjp(adj('khó')))), pp(p('ở'), np(n('thư viện'))))]).

derived('s19_adjp', 's19', adjp, ['tuần trước', ',', 'minh', 'trả', 'tạp chí', 'cũ'],
    [s(advp_time('tuần trước'), ',', np(pn('minh')),
       vp(v('trả'), np(n('tạp chí'), adjp(adj('cũ')))))]).

derived('s20_adjp', 's20', adjp, ['nam', 'không', 'mượn', 'tờ', 'báo', 'mới'],
    [s(np(pn('nam')),
       vp(neg('không'), v('mượn'), np(np(un('tờ'), n('báo')), adjp(adj('mới')))))]).
