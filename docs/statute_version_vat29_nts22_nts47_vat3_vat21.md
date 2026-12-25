# 조문 시점 대조: vat29 · nts22 · nts47 · vat3 · vat21

2026-12-25, 에이전트 대조. **사람의 검토는 거치지 않았다.** 비교 기준 `2eb8e89a`.

## 결과
- 증명 105건과 부분 증명 6건을 모두 적었다. 증명 수는 그대로이고 내린 것은 없다.
- 규칙에서 시점이 틀린 곳을 고쳤다(아래). 지금 있는 증명의 결론은 바뀌지 않았다.
- 적용 판을 특정하거나 찾지 못한 것은 표에 "확인 못 함"으로 적었다.

## 고친 규칙
| 규칙 | 어긋남 | 근거 |
|---|---|---|
| nts22 `claimDeadline` | 3년에서 끝나 2016년 신고·2020년 증액에 `OriginalClosed`가 증명됨 | 국기법 §45의2 (4ec149c634c), 제12848호 부칙 제7조: 2015-01-01에 3년이 안 지난 분은 5년 |
| nts22 `ClaimOpen.withinThreeYears` | 시점 제한이 없어 2년 기간이던 2004년 증액에 "다툼 가능"이 증명됨 | 제7582호 부칙. 증액 2006-07-13 이후 조건 |
| nts22 `OriginalClosed.assessed` | "3년 지남"이 5년 기간의 사건에도 "못 다툼"이 됨 | 제12848호 부칙. 증액 2014년까지로 제한 |
| nts22 `AppealOpen` | 60일 시기의 처분에 90일 적용 | 90일은 1998-11-02 이후 처분부터: 국기법 제5579호 부칙 제5조②, 지방세법 제5615호 부칙②(1999-01-01 때 60일이 안 지난 처분). 그 전 60일은 부과처분의 1995년 이후 처분에만 |
| nts47 `NoReturnBreach`·`PriorGiftOmitted` | 2010-01-15 증여를 2010-04-20 신고하면 무신고로 증명됨 | 상증법 §68① 말일부터 3월, 제9269호 부칙 제2조(2009-01-01 증여분부터. 제9916호는 "3개월"로 표현만 바꿨다) |

## 방법
- 괄호의 해시는 이번에 `LEGALIZE_KR`에서 그 판을 열어 본 커밋이다. "(표)"는 각 영역 `versions.md`·`rules.json`의 기존 대조를
  사건 시점과 견준 것으로, 그 판을 이번에 다시 열지 않았다. "법리"는 그 갈래에 조문의 수치·기한이 없다는 뜻이다.
- 커밋 날짜는 1970년 전 이력에서 깨져 있어 frontmatter의 공포일자·시행일자로 판을 골랐다. 시행일 전 판은 건너뛰었다.
- 문단 일부만 뽑아 본 조문이 있다. 조문 전체와 부칙을 모두 읽은 것은 아니다.

## 쟁점별

### vat29 (27)

| 쟁점 | 사건 시점 | 대조한 조문·판 | 결과 |
|---|---|---|---|
| 2000두369-1 | 1997년 1기 | 법 §13② 국고보조금 (b2b691a8). 보조사업 수행자 요건은 법리 | 맞음 |
| 2001두10707-1 | 공급일 없음(선고 2001) | 법 §13①. 납부대행 여부는 법리 | 맞음(공급일 없음, 날짜 분기 없음) |
| 2001두6586-1 | 1994~1996 | 법 §13②1, §6② (b2b691a8), 영 §52② (6483b06b), 영 §15① (bdb11a08). 2007 전 결제할인 제외 분기 확인 | 맞음 |
| 2002두4051-4 | 1990년대 매립용역 | 법 §13①2 시가 (facb9990 이후 같은 문언). 공사비 총액은 법리. 영 §48⑥(2001 신설)은 표 | 맞음 |
| 2007두10389-7 | 1999년 1기 | 법 §13①2 (68f9789f). 대가 가액을 시가로 보는 영 §50①2는 2012-02-02 신설(표) | 맞음 |
| 2007두9778-1 | 공급일 없음 / 2011~2012 | 법 §13① (e40da0fc 외). 납부대행은 법리 | 맞음 |
| 2008두18939-1 | 2001~2005 | 법 §13①2 (ae7e4a36 무렵). 영 §50①2 2012 신설(표) | 맞음 |
| 2009두10901-1 | 2003년 1기 | 영 §48⑧ 세관장 징수 요건 (e62c49a8) | 맞음 |
| 2011두8178-1 | 2005년 2기 | 법 §13②1 (ae7e4a36 무렵), 영 §52② (b37ed625). 사후 사유 에누리는 법리, 2007 전 결제할인 분기 | 맞음 |
| 2011두8178-2 | 2005년 2기 | 법 §13②1 (ae7e4a36 무렵), 영 §52② (b37ed625). 사후 사유 에누리는 법리, 2007 전 결제할인 분기 | 맞음 |
| 2011두8178-3 | 2005년 2기 | 법 §13①. 갈음하는 돈은 법리 | 맞음 |
| 2017두51983-2 | 2008~2009 | 법 §13① (e40da0fc). 영 §50①2 2012 신설(표) | 맞음 |
| 2018두39027-2 | 2008~2009 | 법 §13① (e40da0fc). 영 §50①2 2012 신설(표) | 맞음 |
| 2018두57063-1 | 공급일 없음 / 2011~2012 | 법 §13① (e40da0fc 외). 납부대행은 법리 | 맞음 |
| 2022두49984-1 | 2012~2016 | 법 §13①·§29. 할인 회수는 법리 | 맞음 |
| 2025두34733-1 | 2017년 1기 | 법 §29⑤ (1ad22371), 영 §61①9 (96b1cfe0, 2017-04-01 시행), 위임 §29③6은 2018-01-01(표) | 맞음 |
| 86누229-1 | 판결문에 과세기간 없음 | 영 §48의2③ 안분은 1980-12-31(9f4efd55, 1981 시행) 판부터 있음 | 확인 못 함: 과세기간을 몰라 적용 판을 특정 못 함. 상태 유지 |
| 86누510-2 | 1983~1985 또는 없음 | 영 §50① 정상거래 가격 (699134ae). 임대료 산식 배척은 법리 | 맞음(86누510·801은 과세기간 문구 없음) |
| 86누647-1 | 판결문에 과세기간 없음 | 영 §48의2③ 안분은 1980-12-31(9f4efd55, 1981 시행) 판부터 있음 | 확인 못 함: 과세기간을 몰라 적용 판을 특정 못 함. 상태 유지 |
| 86누801-1 | 1983~1985 또는 없음 | 영 §50① 정상거래 가격 (699134ae). 임대료 산식 배척은 법리 | 맞음(86누510·801은 과세기간 문구 없음) |
| 87누628-1 | 1983~1985 또는 없음 | 영 §50① 정상거래 가격 (699134ae). 임대료 산식 배척은 법리 | 맞음(86누510·801은 과세기간 문구 없음) |
| 88누1417-2 | 1981 / 1990~1992 | 법 §13②, 연체료 제외 §13②5는 1999-01-01 신설(표) | 맞음 |
| 89누169-2 | 1983·1985년 | 영 §48의2③ (699134ae, 9d3fe33d) | 맞음 |
| 89누169-3 | 1983·1985년 | 영 §48의2③ (699134ae, 9d3fe33d) | 맞음 |
| 89누2332-4 | 1979~1981 | 법 §13① (146f1632, facb9990). 원자재 공제는 법리 | 맞음 |
| 92누9715-3 | 1981-01-29 | 영 §48⑦ (9f4efd55). 징수 요건은 2001년부터 | 맞음 |
| 99두12229-1 | 1981 / 1990~1992 | 법 §13②, 연체료 제외 §13②5는 1999-01-01 신설(표) | 맞음 |

### nts22 (33)

| 쟁점 | 사건 시점 | 대조한 조문·판 | 결과 |
|---|---|---|---|
| 2000두8608-2 | 1993 귀속 | 구 소득세법 §8·§119, 국기법 §18②(b0c4dfb5). 성립일 비교는 법리 | 맞음 |
| 2002두1878-2 | 2002 전합(부분 증명) | 소득세령 §192②. 처분성은 법리 | 맞음 |
| 2003두8814-1 | 1995~1997 지급, 1998 정리개시 | 국기법 §21②1 원천징수=지급 시 (12302f46) | 맞음. 회사정리법 조문은 LEGALIZE_KR에 없어 확인 못 함 |
| 2004두4604-4 | 2000년대 초·중반 | 국기법 §21① (25575d21 무렵), 소득세령 §192 (표) | 맞음 |
| 2004두9944-2 | 2000년대 초·중반 | 국기법 §21① (25575d21 무렵), 소득세령 §192 (표) | 맞음 |
| 2006두17390-1 | 경정 2002~2007 | 국기법 §22의2 (25575d21). 흡수는 법리 | 맞음 |
| 2006두187-2 | 2000년대 초·중반 | 국기법 §21① (25575d21 무렵), 소득세령 §192 (표) | 맞음 |
| 2006두3803-1 | 2001 정정 통지, 2003 징수(부분 증명) | 취소·철회한 통지로는 징수할 수 없다는 법리. 수치·기한 없음 | 맞음(법리) |
| 2008두17134-2 | 경정 2002~2007 | 국기법 §22의2 (25575d21). 흡수는 법리 | 맞음 |
| 2008두22280-1 | 2004 신고납부, 2005 증액 | 지방세법 §73 90일 (96ef7f42), 국기법 §61 90일 | 맞음 |
| 2009두14439-1 | 2006 통지 | 법인령 §106① (e09e84a3 무렵), 국징법. 하자 승계는 법리 | 맞음 |
| 2009두22850-1 | 2007~2008 예정신고 | 소득세법 §105① (57ce56a4), 국징법 §21 (a77303fb) | 맞음 |
| 2009두22850-2 | 2007~2008 예정신고 | 소득세법 §105① (57ce56a4), 국징법 §21 (a77303fb) | 맞음 |
| 2009두5510-1 | 2005~2006 | 소득금액 감액. 조문 수치 없음 | 맞음(법리) |
| 2010두27523-1 | 2007 개시결정 | 채무자회생법 §118·§251 (c492db3c) | 맞음 |
| 2010두3428-1 | 2007-11-15 양도 | 국기법 §41① (3eaeb4ec), 영 §22·§10의2 (90a20846) | 맞음 |
| 2010두3428-2 | 2007-11-15 양도 | 국기법 §41① (3eaeb4ec), 영 §22·§10의2 (90a20846) | 맞음 |
| 2010두3428-3 | 2007-11-15 양도 | 국기법 §41① (3eaeb4ec), 영 §22·§10의2 (90a20846) | 맞음 |
| 2011두14227-2 | 2008 통지 | 소득세령 §192① (8beb5d10), 소득세법 §39 (df86d3d1) | 맞음 |
| 2011두4855-1 | 신고기한 2003·2005-03-31 | 국기법 §45의2 (a447b017 2년, 79c1533c 3년, 4ec149c6 5년), 제7582·12848호 부칙. 2015 전에 3년이 지남 | 맞음(규칙에 5년 갈래 추가, 결론 불변) |
| 2011두4855-2 | 신고기한 2003·2005-03-31 | 국기법 §45의2 (a447b017 2년, 79c1533c 3년, 4ec149c6 5년), 제7582·12848호 부칙. 2015 전에 3년이 지남 | 맞음(규칙에 5년 갈래 추가, 결론 불변) |
| 2012두12822-1 | 2009-04-08 증액 | 국기법 §45의2 (70bf7111) | 고침: 2006-07-13 이후 증액 조건 추가, 결론 불변 |
| 2018두57490-1 | 2010 처분, 2012 증액 | 국기법 §45의2 3년, §61 90일 | 고침: "3년 지남" 갈래를 2014년까지의 증액으로 제한, 결론 불변 |
| 78누143-1 | 1970년대 증여 | 통지 대상은 법리. 당시 상속세법 판 없음 | 확인 못 함: 상속세법. 상태 유지 |
| 79누145-1 | 1977-03~05 | 국기법 §61① 60일, §66④ 준용 (4a018876) | 맞음(55일) |
| 83누279-1 | 1979~1981 무렵 | 지방세령 §142 1년 6월 (대통령령 9439) | 맞음. 시행규칙 289호 석물 제조장 항목은 확인 못 함 |
| 83누43-1 | 판결문에 날짜 없음 | 지방세령 §142 1년 6월 (대통령령 9439) | 맞음(날짜가 없어 판은 판결의 인용에 기댐) |
| 86누369-1 | 1974 중도금 | 부동산투기억제특별조치세법 폐지 1975-01-01 | 확인 못 함: 그 법이 LEGALIZE_KR에 없음. 상태 유지 |
| 87누607-1 | 1983~1984 | 증여 성립 후 합의해제는 법리. 상속세법 §29의2④ 당시 판 없음 | 확인 못 함(상속세법은 1996부터). 상태 유지 |
| 88누7996-1 | 1981 상속(부분 증명) | 상속세법 §25의2(제3578호) 당시 판 없음 | 확인 못 함. 상태 유지 |
| 91누13670-3 | 1987 예규 | 국기법 §18③ (8c250702) | 맞음 |
| 92누848-1 | 1989 | 특별부가세의 손익 확정은 법리 | 맞음(법리) |
| 97누18479-1 | 1996 감액 | 감액 뒤 남은 처분은 법리 | 맞음(법리) |

### nts47 (32)

| 쟁점 | 사건 시점 | 대조한 조문·판 | 결과 |
|---|---|---|---|
| 2000두5944-2 | 1994 전 양도 | 구 소득세법 §121① (fdc39737 표). 요건만 | 맞음 |
| 2002두10643-1 | 1995~1997 사업연도 | 법인세법 §41① (bc6977e5) | 맞음 |
| 2005두3714-3 | 1998~2003(부분 증명) | 미납부 그 자체. 수치 없음 | 맞음(정의) |
| 2010두12347-2 | 2006 증여, 2005 종전 증여 | 상증법 §31④·§47② 10년·1천만원 (064e9324) | 맞음(2010 전 신고기한 분기) |
| 2010두12347-4 | 2006 증여 | 국징법 §9① (a9c000e1) | 맞음 |
| 2010두12347-5 | 2006 증여 | 국징법 §9① (a9c000e1) | 맞음 |
| 2013두12362-1 | 2007·2008 사업연도 | 국기법 §47의3② (07f728db) | 맞음 |
| 2014두11618-3 | 2011년 1기 | 국기법 §47의5① (0502f400), 부가법 §17②2 (7e75ce8f) | 맞음 |
| 2015두46963-2 | 2010-12-30 증여(기한 2011-03-31) | 국기법 §47의3③→§47의2⑧ (0502f400, 2010-12-27 신설) | 맞음 |
| 2015두52616-1 | 2013 수입 | 관세법 §42① (a291a7da). 본세 없으면 부과 불가는 법리 | 맞음 |
| 2015두52616-2 | 2013 수입 | 관세법 §42① (a291a7da). 본세 없으면 부과 불가는 법리 | 맞음 |
| 2015두56120-1 | 2013 수입 | 관세법 §42① (a291a7da). 본세 없으면 부과 불가는 법리 | 맞음 |
| 2015두56120-2 | 2013 수입 | 관세법 §42① (a291a7da). 본세 없으면 부과 불가는 법리 | 맞음 |
| 2015두59259-1 | 2010-08-12 상속 | 국기령 §27의2②2다 (제21316호, 표) | 맞음 |
| 2016두35335-2 | 2010년 1·2기 | 국기법 §47의3 (989dd8f5 표) | 맞음 |
| 2016두35335-3 | 2010년 1·2기 | 국기법 §47의3 (989dd8f5 표) | 맞음 |
| 2016두53180-1 | 2013 / 2019~2020 | 본세 부존재는 법리 | 맞음(법리) |
| 2017두38959-3 | 2005~2010 사업연도 | 2007 전: 법인세법 §76①·영 §118④(표). 2007 후: 국기법 §47의3② | 맞음 |
| 2017두65159-2 | 2002·2007 증여 | 상증법 §68① 증여일부터 3월 (7337f70a 등), 국기법 §47의2 (07f728db) | 맞음(신고기한 규칙 고침, 이 사건 결론 불변) |
| 2017두65159-5 | 2002·2007 증여 | 상증법 §68① 증여일부터 3월 (7337f70a 등), 국기법 §47의2 (07f728db) | 맞음(신고기한 규칙 고침, 이 사건 결론 불변) |
| 2017두68417-1 | 2002·2007 증여 | 상증법 §68① 증여일부터 3월 (7337f70a 등), 국기법 §47의2 (07f728db) | 맞음(신고기한 규칙 고침, 이 사건 결론 불변) |
| 2018두34848-1 | 2010·2011 귀속 | 국기법 §47의2·§47의5. 기한 내 신고·미납 비교 | 맞음 |
| 2018두34848-2 | 2010·2011 귀속 | 국기법 §47의2·§47의5. 기한 내 신고·미납 비교 | 맞음 |
| 2019두31730-2 | 2009~2014 | 국기법 §47의3② (표) | 맞음 |
| 2019두58896-1 | 2011·2014 귀속 | 국기법 §47의2②·§47의3 (표). 요건 문언 "부당"→"부정" | 맞음 |
| 2019두58896-2 | 2011·2014 귀속 | 국기법 §47의2②·§47의3 (표). 요건 문언 "부당"→"부정" | 맞음 |
| 2023두41314-3 | 2011~2017 | 국기법 §26의2①1·1의2 (b969b56c). 1의2에 없는 가산세의 10년은 법리 | 맞음(법리) |
| 2025두33285-1 | 2013 / 2019~2020 | 본세 부존재는 법리 | 맞음(법리) |
| 91누13113-1 | 1990년 1기 | 부가법 §22, 국기법 §45 (표) | 맞음 |
| 95누14602-2 | 판결문에 귀속연도 없음(1994 전) | 소득세법 §121① 100분의 10 (dabde4f7 1989, 696974e1 1991) | 맞음(두 판이 같음) |
| 95누15704-2 | 1992 무렵 | 국기법 §41① (cb975eb8) | 맞음 |
| 96누6745-2 | 1990년대(부분 증명) | 지방세법 §121① (cb9701bc) | 맞음(정의) |

### vat3 (5)

| 쟁점 | 사건 시점 | 대조한 조문·판 | 결과 |
|---|---|---|---|
| 2003두5754-1 | 1995-03-07 설립 | 국기법 §13, 인가·등록 단체는 1994-01-01부터(영 14076 부칙, 표) | 맞음 |
| 2018두33005-3 | 2009년 1기 | 부가법 §2·§6⑤ (e40da0fc). 신탁 특례는 2018부터 | 맞음 |
| 82누546-1 | 1981년 2기 | 부가법 §2① (facb9990), 국기법 §14① (1d9fda78) | 맞음 |
| 90누6958-1 | 1984 무렵 | 부가법 §2① | 맞음 |
| 92누5225-1 | 1989(부분 증명) | 부가칙 §1① 1회 취득·2회 판매 (c5abdde1) | 맞음 |

### vat21 (14)

| 쟁점 | 사건 시점 | 대조한 조문·판 | 결과 |
|---|---|---|---|
| 2004두12117-1 | 1996~2000 | 부가법 §11①4, 영 §26①1·1의2 (132e25e5, d97a341f), 배제 규칙 §9의4 (c30793ac, 07f9f766, 4f2e20c9): 광고는 배제 대상 아님 | 맞음 |
| 2004두8224-1 | 2001 무렵 | 부가법 §11①1, 영 §24① | 맞음 |
| 2005두12718-1 | 1996~2001 | 영 §26①1 "외국환은행에서 원화로"; 상계 인정 방법은 2009-03-26 규칙 §9의3 (65de3dfe) | 맞음 |
| 2007두18093-1 | 1999년 1기 | 영 §24② 내국신용장·구매승인서 (993efbb4) | 맞음 |
| 2016두49679-1 | 2009~2012 | 영 §24②1 (fd730a3d) | 맞음 |
| 83누409-1 | 1982 이전 | 영 §26①4 외환증서·원화 수령 요건 (be383149), 10981호에서 삭제 (699134ae) | 맞음 |
| 84누571-1 | 1983~1984 무렵 | 영 §26①1 (699134ae). 직접계약은 법리, 1의2는 1984-01-01 | 맞음 |
| 84누648-1 | 1983~1984 무렵 | 영 §26①1 (699134ae). 직접계약은 법리, 1의2는 1984-01-01 | 맞음 |
| 85누248-1 | 1983~1984 무렵 | 영 §26①1 (699134ae). 직접계약은 법리, 1의2는 1984-01-01 | 맞음 |
| 85누369-1 | 1977~1982 | 영 §26①1 (be383149): 업종 제한 없음. 1977년 2기: 제8787호 부칙 ②(1호는 최초 확정신고분부터). 종전 열거(e9c35c00)에도 물품매도확약서 발행이 있음 | 맞음 |
| 85누484-1 | 1977~1982 | 영 §26①1 (be383149): 업종 제한 없음. 1977년 2기: 제8787호 부칙 ②(1호는 최초 확정신고분부터). 종전 열거(e9c35c00)에도 물품매도확약서 발행이 있음 | 맞음 |
| 85누539-1 | 1977~1982 | 영 §26①1 (be383149): 업종 제한 없음. 1977년 2기: 제8787호 부칙 ②(1호는 최초 확정신고분부터). 종전 열거(e9c35c00)에도 물품매도확약서 발행이 있음 | 맞음 |
| 88누2182-1 | 1988 이전 | 영 §26①2 직접 도급 (b6af5935) | 맞음 |
| 99두9247-1 | 1990년대 | 영 §24① 수출=내국물품 반출 (8ee351ba) | 맞음 |

## 조문에서 나올 값을 전제로 받은 것
| 전제 | 쓰는 증명 | 값을 바꾸면 |
|---|---|---|
| `increaseWithinThreeYears` (기간 계산 결과) | 2012두12822-1, 2018두57490-1 | 2012두12822는 `false`면 당초분을 다툴 수 없다(아래 시험). 신고기한 날짜가 판결문에 없어 계산으로 바꾸지 못했다 |
| `exclusionLapsed` (1년 6월 경과) | 83누279-1, 83누43-1 | `false`면 중과가 증명되지 않는다 |

Lean 기본값(`World.base`의 `date := 0` 등)은 모델에만 쓰이고 정리는 모든 `World`에 대해 증명되므로, 날짜 분기가 있는 갈래는
전제에 날짜가 있어야 증명된다. 날짜를 옮기면 결론이 뒤집히는 것은 아래 `values.lean`으로 확인했다.

## 시험 명령과 출력
`source …/vjk/env.sh; LEAN_NUM_THREADS=2`, `lake env lean <임시파일>`.

고치기 전 `before.lean` (네 반대 사례가 모두 증명됨): 출력 없음, `before exit=0`.
```lean
import VerifiedJudgeKr.NTS.Correction.Rules
import VerifiedJudgeKr.NTS.PenaltyKind.Rules
section
open VJK.NTS.Correction
-- 2016-03-31 신고기한(경정청구 5년 → 2021-03-31), 2020-01-01 증액: 청구기간이 남았는데 "못 다툼"이 증명된다
example : OriginalClosed { World.base with originalForm := some .taxReturn, filingDeadline := some 20160331, increaseOn := some 20200101 } :=
  .returned 20160331 20200101 rfl rfl (by decide) rfl (by decide)
-- 2004년 증액(당시 청구기간 2년): "3년 안"만으로 "다툴 수 있음"이 증명된다
example : OriginalCancellable { World.base with originalForm := some .assessment, returnFiled := some true, increaseWithinThreeYears := some true, increaseOn := some 20040601 } :=
  .claim (.withinThreeYears rfl rfl rfl)
-- 1996년 처분(당시 불복기간 60일)의 80일 뒤 증액: "불복기간 남음"이 증명된다
example : AppealOpen { World.base with originalForm := some .assessment, originalOn := some 19960101, increaseOn := some 19960321 } :=
  ⟨Or.inl rfl, _, _, rfl, rfl, by decide⟩
end
section
open VJK.NTS.PenaltyKind
-- 2010-01-15 증여(기한 2010-04-30), 2010-04-20 신고: 기한 안인데 무신고가 증명된다
example : NoReturnBreach { World.base with giftOn := some 20100115, filing := .on 20100420 } :=
  ⟨_, rfl, by decide⟩
end
```
고친 뒤: `before.lean`은 오류가 난다. `after.lean`은 `'exclusive' depends on axioms: [propext, Quot.sound]`, `after exit=0`.
```lean
import VerifiedJudgeKr.NTS.Correction.Rules
import VerifiedJudgeKr.NTS.PenaltyKind.Rules
section
open VJK.NTS.Correction
example : claimDeadline 20160331 = 20210331 := by decide
example : claimDeadline 20111231 = 20141231 := by decide
example : claimDeadline 20120101 = 20170101 := by decide
example : claimDeadline 20110331 = 20140331 := by decide
example : claimDeadline 20030331 = 20050331 := by decide
example : ¬ OriginalClosed { World.base with originalForm := some .taxReturn, filingDeadline := some 20160331, increaseOn := some 20200101 } := by
  intro h
  cases h with
  | returned f i _ g2 _ g4 g5 => cases g2; cases g4; exact absurd g5 (by decide)
  | localPaid _ _ g1 => cases g1
  | assessed _ _ g1 => cases g1
example : ¬ OriginalCancellable { World.base with originalForm := some .assessment, returnFiled := some true, increaseWithinThreeYears := some true, increaseOn := some 20040601 } := by
  intro h
  cases h with
  | claim h =>
    cases h with
    | byDeadline f i g1 => cases g1
    | withinThreeYears i g1 g2 => cases g1; exact absurd g2 (by decide)
  | appeal h => obtain ⟨_, o, i, ho, _⟩ := h; cases ho
example : ¬ AppealOpen { World.base with originalForm := some .assessment, originalOn := some 19960101, increaseOn := some 19960321 } := by
  rintro ⟨_, o, i, ho, _, h, _⟩; cases ho; exact absurd h (by decide)

theorem exclusive (w : World) (hc : OriginalClosed w) (ho : OriginalCancellable w) : False := by
  cases ho with
  | claim h =>
    cases h with
    | byDeadline f i h1 h2 _ h4 h5 =>
      cases hc with
      | returned f' i' _ g2 _ g4 g5 =>
        rw [h2] at g2; rw [h4] at g4; cases g2; cases g4; exact absurd g5 (Nat.not_lt.mpr h5)
      | localPaid _ _ g1 => rw [h1] at g1; cases g1
      | assessed _ _ g1 => rw [h1] at g1; cases g1
    | withinThreeYears _ _ _ h1 _ h3 =>
      cases hc with
      | returned _ _ g1 => rw [h1] at g1; cases g1
      | localPaid _ _ g1 => rw [h1] at g1; cases g1
      | assessed _ _ _ _ _ _ _ g => rw [h3] at g; cases g
  | appeal h =>
    obtain ⟨hf, o, i, ho, hi, _, hle⟩ := h
    cases hc with
    | returned _ _ g1 => rcases hf with hf | hf <;> (rw [hf] at g1; cases g1)
    | localPaid o' i' _ _ g3 g4 g5 => rw [ho] at g3; rw [hi] at g4; cases g3; cases g4; omega
    | assessed o' i' _ _ g3 g4 g5 => rw [ho] at g3; rw [hi] at g4; cases g3; cases g4; omega
#print axioms exclusive
end
section
open VJK.NTS.PenaltyKind
example : ¬ NoReturnBreach { World.base with giftOn := some 20100115, filing := .on 20100420 } := by
  rintro ⟨g, hg, h⟩; cases hg; exact absurd h (by decide)
example : NoReturnBreach { World.base with giftOn := some 20100115, filing := .on 20100501 } := ⟨_, rfl, by decide⟩
end
```
값·날짜 시험 `values.lean`: 출력 없음, `values exit=0`.
```lean
import VerifiedJudgeKr.VAT.TaxBase.Rules
import VerifiedJudgeKr.VAT.ZeroRate.Rules
import VerifiedJudgeKr.VAT.Taxpayer.Rules
import VerifiedJudgeKr.NTS.PenaltyKind.Rules
import VerifiedJudgeKr.NTS.Correction.Rules

section
open VJK.VAT.TaxBase
-- 연체료: 1999년 공급의 한도 초과분만 들어간다(88누1417 1981, 99두12229 1990은 밖)
example : ¬ Included { World.base with item := .latePaymentCharge, date := 19810831, lateChargeWithinLimit := some false } := by
  simp [Included, LateChargeInBase]
example : Included { World.base with item := .latePaymentCharge, date := 19990701, lateChargeWithinLimit := some false } := by
  simp [Included, LateChargeInBase]
-- 보세구역(92누9715 1981): 2001년부터는 세관장 징수가 없으면 결론이 뒤집힌다
example : ¬ Included { World.base with item := .bondedImportBase, date := 19810129, recipientImports := some true } := by
  simp [Included]
example : Included { World.base with item := .bondedImportBase, date := 20010101, recipientImports := some true } := by
  simp [Included, World.base]
-- 제3자적립 점수(2025두34733 2017): 2018년이면 뒤집힌다
example : ¬ Included { World.base with item := .reimbursedThirdPartyPoints, date := 20170401 } := by
  simp [Included, MileageRuleInForce]
example : Included { World.base with item := .reimbursedThirdPartyPoints, date := 20180101 } := by
  simp [Included, MileageRuleInForce]
-- 금전 외 대가(2008두18939 등): 2012-02-02부터는 정상거래 실례가 없으면 받은 가액도 허용
example : ¬ MethodAllowed { World.base with basis := .receivedValue, date := 20080701, noComparable := True } := by
  simp [MethodAllowed, World.base]
example : MethodAllowed { World.base with basis := .receivedValue, date := 20120202, noComparable := True } := by
  simp [MethodAllowed, World.base]
end

section
open VJK.VAT.ZeroRate
-- 열거주의(2002-): 1996년 공급은 열거 없이 되지만 2002년이면 안 된다(2004두12117)
example : ListedOk { World.base with supplyYear := some 1996 } := by simp [ListedOk, World.base]
example : ¬ ListedOk { World.base with supplyYear := some 2002 } := by simp [ListedOk, World.base]
-- 외국정부기관(83누409): 10981호 전에는 현금 수령이면 안 되고, 1983년부터는 된다
example : ¬ GovSupply { World.base with recipient := some .foreignGov, payment := some .cash, decreeBefore := some 10979 } := by
  simp [GovSupply, World.base]
example : GovSupply { World.base with recipient := some .foreignGov, payment := some .cash, supplyYear := some 1983 } := by
  simp [GovSupply, World.base]
-- 상계(2005두12718 1996): 2010년이면 뒤집힌다
example : ¬ ReceiptByBank { World.base with payment := some .offset, hasPE := some false, supplyYear := some 1996 } := by
  simp [ReceiptByBank, World.base]
example : ReceiptByBank { World.base with payment := some .offset, hasPE := some false, supplyYear := some 2010 } := by
  simp [ReceiptByBank, World.base]
end

section
open VJK.VAT.Taxpayer
-- 인가·등록 단체(2003두5754, 1995 설립): 1993년 설립·연도 미상이면 적용이 증명되지 않는다
example : ¬ AuthorizedRuleApplies { World.base with orgEstablished := some 19930101 } := by
  simp [AuthorizedRuleApplies, World.base]
example : AuthorizedRuleApplies { World.base with orgEstablished := some 19950307 } := by
  simp [AuthorizedRuleApplies, World.base]
end

section
open VJK.NTS.PenaltyKind
-- 95누14602-2: 산출세액의 100분의 10 외의 금액은 증명되지 않는다
example : ¬ NoFilingAmount { World.base with filing := .missed, computedTax := some 415873716 } 11587371 := by
  rintro ⟨_, t, ht, h⟩; cases ht; exact absurd h (by decide)
-- 증여세 신고기한(2017두65159, 68417)
example : NoReturnBreach { World.base with giftOn := some 20070810, filing := .on 20080317 } := ⟨_, rfl, by decide⟩
example : ¬ NoReturnBreach { World.base with giftOn := some 20071229, filing := .on 20080329 } := by
  rintro ⟨g, hg, h⟩; cases hg; exact absurd h (by decide)
example : NoReturnBreach { World.base with giftOn := some 20071229, filing := .on 20080330 } := ⟨_, rfl, by decide⟩
end

section
open VJK.NTS.Correction
-- 기간 판단 전제: "3년 안"을 뒤집으면 2012두12822의 결론(당초분 다툼)이 서지 않는다
example : ¬ OriginalCancellable { World.base with originalForm := some .assessment, returnFiled := some true, increaseWithinThreeYears := some false, originalOn := some 20080901, increaseOn := some 20090408 } := by
  intro h
  cases h with
  | claim h =>
    cases h with
    | byDeadline f i g => cases g
    | withinThreeYears i _ _ _ _ g => cases g
  | appeal h => obtain ⟨_, o, i, ho, hi, _, hle⟩ := h; cases ho; cases hi; exact absurd hle (by decide)
-- 1년 6월 판단 전제(83누279, 83누43)
example : ¬ PropertySurchargeArises { World.base with exclusionLapsed := some false } := by
  rintro ⟨h, _⟩; cases h
end
```

## 못 본 것
- 못 본 쟁점 ID는 없다. 다만 표의 "(표)"와 "확인 못 함"은 위에 적은 대로다.
- 미증명 쟁점은 대상이 아니어서 보지 않았다.
- 규칙 가운데 증명이 쓰지 않는 갈래의 시점은 전부 점검하지 않았다. nts47 `HeavyLawful`은 가산세율 시행 시점
  (2007 전에는 부가세에 중과 없음)을 조건에 두지 않는다. 이 술어를 성립으로 증명한 쟁점은 없다.
- vat21 `ListedOk`는 2002년 전을 모두 제한 없음으로 읽는다. 1977-07-01~12-31에는 §26①1이 열거 용역(보세가공·광고·자료처리·
  물품매도확약서 발행 등)만이었다. 걸리는 85누539-1은 물품매도확약서 발행이라 결론이 같다.
- vat21 규칙은 1992~2000년의 영세율 배제 업종(부가칙 §9의4)을 옮기지 않았다. 해당하는 증명(2004두12117-1)은 배제 대상이 아니다.
