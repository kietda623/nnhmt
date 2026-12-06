:- encoding(utf8).

test_case(t04, ['an', 'đã', 'làm việc', 'tại', 'nhà'],
    [s(np(pn('an')), vp(advp(adv('đã')), v('làm việc'), pp(p('tại'), np(n('nhà'))))),
     s(np(pn('an')), vp(advp(adv('đã')), v('làm việc')), pp(p('tại'), np(n('nhà'))))]).

test_case(t05, ['hôm qua', ',', 'hoa', 'chưa', 'trả', 'báo', 'ở', 'lớp'],
    [s(advp_time('hôm qua'), ',', np(pn('hoa')),
       vp(neg('chưa'), v('trả'), np(n('báo')), pp(p('ở'), np(n('lớp'))))),
     s(advp_time('hôm qua'), ',', np(pn('hoa')),
       vp(neg('chưa'), v('trả'), np(n('báo'))), pp(p('ở'), np(n('lớp'))))]).

test_case(t06, ['anh ấy', 'mượn', 'ba', 'quyển', 'sách', 'này', 'trong', 'thư viện'],
    [s(np(pn('anh ấy')),
       vp(v('mượn'), np(det(cd('ba')), np(np(un('quyển'), n('sách')), dem('này'))),
          pp(p('trong'), np(n('thư viện'))))),
     s(np(pn('anh ấy')),
       vp(v('mượn'), np(det(cd('ba')), np(np(un('quyển'), n('sách')), dem('này')))),
       pp(p('trong'), np(n('thư viện'))))]).

test_case(t07, ['an', 'nghỉ', 'báo'], []).
test_case(t08, ['an', 'đọc', 'báo'],
    [s(np(pn('an')), vp(v('đọc'), np(n('báo'))))]).

test_case(t09, ['minh', 'đọc', 'tờ', 'tạp chí'], []).
test_case(t10, ['minh', 'đọc', 'cuốn', 'tạp chí'],
    [s(np(pn('minh')), vp(v('đọc'), np(un('cuốn'), n('tạp chí'))))]).

test_case(t11, ['hôm qua', 'an', 'nghỉ'], []).
test_case(t12, ['hôm qua', ',', 'an', 'nghỉ'],
    [s(advp_time('hôm qua'), ',', np(pn('an')), vp(v('nghỉ')))]).
