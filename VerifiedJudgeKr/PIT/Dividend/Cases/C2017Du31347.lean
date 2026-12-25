import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2022-03-31 선고 2017두31347 (법인세징수처분등취소청구)

원문: precedent-kr `세무/대법원/대법원_2022-03-31_2017두31347.md` (sha256 `4493cca2ec5322a0…`).
문장 대장: `docs/pit17/ledger/2017두31347.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2017Du31347

namespace I1

/-!
## 쟁점 2017두31347-1 — 검증용(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s23] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 의제배당 금액을 가르는 DCC의 감자 대상 주식 취득가액(102억 1,160만 원)은 피고의 처분 설명 문장(s16)에만 있다. 실질귀속자가 DCC라는 판단을 전제로 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 주식 중 40만 주에 대한 유상감자를 실시하고" -/
  f1 : w.event = some .reduction
  /-- [s13] 원문: "감자대가 930억 2,000만 원" -/
  f2 : w.received = some 93020000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := some .reduction
    received := some 93020000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C2017Du31347
