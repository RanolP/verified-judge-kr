import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2015-11-26 선고 2014두335 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-11-26_2014두335.md` (sha256 `240af3168e8f1c86…`).
원심: 서울고등법원 2013-12-06 선고 2013누8976, precedent-kr `세무/하급심/서울고등법원_2013-12-06_2013누8976.md` (sha256 `a9db8a583d3cd365…`).
제1심: 서울행정법원 2013-02-08 선고 2012구합5534, precedent-kr `세무/하급심/서울행정법원_2013-02-08_2012구합5534.md` (sha256 `c66946e5e070f683…`).
문장 대장: `docs/cit52/ledger/2014두335.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2014Du335

namespace I2

/-!
## 쟁점 2014두335-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "따른 과세요건을 갖추었는지 등에 대한 심리·판단이 이루어져야 한다"

**미증명** (court_undetermined): 법원은 콜 옵션 포기가 국제거래로 인정되더라도 시행령 제88조 제1항 제7호의2의 부인 대상이 '될 수 있다'(s41)고만 하고, 이익의 실질 귀속자인 소외 1·2의 거주자 여부와 국내거래·국제거래 여부를 가린 뒤 과세요건 충족을 다시 심리하라며 파기환송했다(s21). 부인 여부의 결론을 내지 않았다. 덧붙여 제7호의2(파생상품 권리 불행사에 의한 이익 분여) 유형은 Form·TypeMet에 없어 거래 형태와 이익 분여 판단(s41)을 옮기지 않았고, 법원이 PGC의 실체를 부인하여 상대방이 누구인지가 정해지지 않았으므로 'PGC가 원고 주식 전부를 보유'(s16)라는 사실도 tiesFromTaxpayer로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조 제1항" -/
  f1 : w.lawBefore = some 10423
  /-- [m1] 원문: "구 법인세법 시행령(2008. 2. 29. 대통령령 제20720호로 개정되기 전의 것) 제88조 제1항 제7호의2" -/
  f2 : w.decreeBefore = some 20720
  /-- [s16] 원문: "2007. 9. 14. 이를 포기하여" -/
  f3 : w.actDate = 20070914

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 20720
    actDate := 20070914 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2014Du335
