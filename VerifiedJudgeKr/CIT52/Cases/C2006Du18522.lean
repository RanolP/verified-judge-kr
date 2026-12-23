import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-09-06 선고 2006두18522 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-06_2006두18522.md` (sha256 `31fa16f21daf0aaa…`).
문장 대장: `docs/cit52/ledger/2006두18522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2006Du18522

namespace I1

/-!
## 쟁점 2006두18522-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s9] 원문: "위와 같은 원심 판단은 정당한 것으로 수긍이 가고, 거기에 법인세법상 부당행위계산 부인 및 인정이자 산정에 관한 법리오해 등의 위법이 없다"

**미증명** (no_facts): (1) 특수관계: '원고는 자신이 주주인 디지틀조선애드'라는 구절뿐이고 지분율, 원고의 주주·임원 쪽 출자관계를 말하는 문장이 없다. '특수관계자에 대한 가지급금'은 피고가 본 내용이다. 규칙은 납세의무자 기준으로 관계를 보므로 원고가 상대방의 주주라는 사실만으로는 Related가 나오지 않는다. (2) 시가: 약정 회수기일과 평균회수기간, 인정이자율 수치가 없다. (3) 경제적 합리성 결여를 말하는 구절이 없다. (4) 채권을 계속 보유했다는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법 시행령(2002. 12. 30. 대통령령 제17826호로 개정되기 전의 것) 제53조 제1항, 제88조 제1항 제6호, 제89조" -/
  f1 : w.decreeBefore = some 17826
  /-- [s9] 원문: "다른 거래처에 대한 평균회수기간을 초과하여 이를 회수하지 않았으므로" -/
  f2 : w.form = .nonCollection
  /-- [s9] 원문: "원고는 자신이 주주인 주식회사 디지틀조선애드" -/
  f3 : ∃ h, Tie.shareholder h ∈ w.tiesFromCounterparty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17826
    form := .nonCollection
    tiesFromCounterparty := [.shareholder {}] }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, ⟨{}, by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2006Du18522
