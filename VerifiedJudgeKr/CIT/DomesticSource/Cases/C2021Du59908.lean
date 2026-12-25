import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2025-09-18 선고 2021두59908 (경정거부처분취소[국내 미등록 특허권 사용료가 한미조세협약상 국내원천소득에 해당하는지 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-09-18_2021두59908.md` (sha256 `b698dc9886ed5d18…`).
문장 대장: `docs/cit93/ledger/2021두59908.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2021Du59908

namespace I1

/-!
## 쟁점 2021두59908-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s67] 원문: "원심판결을 파기하고 사건을 다시 심리·판단하도록"

**미증명** (court_undetermined): 대법원은 종전 판례를 바꾸어 국내 미등록 특허의 특허기술이 국내에서 사실상 사용되었다면 국내원천이라고 했고, 실제 사용 여부를 심리하라며 파기환송했다. 사용 여부 사실이 정해지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 사용료가 ‘국외에 등록되었으나 국내에 등록되지 아니한 특허권’" -/
  f1 : w.patentUnregisteredInKR = true
  /-- [s11] 원문: "원고는 2014 사업연도에 소외 회사에 미화 160만 달러" -/
  f2 : w.asserted = .royalty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    patentUnregisteredInKR := true
    asserted := .royalty }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2021Du59908
