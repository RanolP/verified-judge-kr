import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2001-01-19 선고 99두2277 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-01-19_99두2277.md` (sha256 `ce28d8ce4cb71713…`).
문장 대장: `docs/inh60/ledger/99두2277.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C99Du2277

namespace I1

/-!
## 쟁점 99두2277-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "이러한 원심 판단에는 상고이유에서 지적하는 바와 같이 법 제9조 제2항에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (no_facts): 대법원은 직전 연도 개별공시지가를 쓰게 한 시행령 제5조 제8항이 유효하다고만 판단하고 나머지 상고이유 판단을 생략한 채 환송했다(s8~s10). 시가를 산정하기 어려운 경우인지(HardToAssess w)를 말하는 구절이 없고, 과세관청이 보충적 평가방법을 법령대로 적용했다(w.suppApplied)고 판단한 구절도 없다(조항이 무효가 아니라는 판단뿐이다). 어느 연도의 개별공시지가를 쓸 것인지는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호로 전문 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s7] 원문: "1996. 5. 15. 증여된 이 사건 토지" -/
  f2 : w.cause = .gift
  /-- [s7] 원문: "1996. 5. 15. 증여된 이 사건 토지" -/
  f3 : w.baseDate = 19960515
  /-- [s7] 원문: "1996. 5. 15. 증여된 이 사건 토지" -/
  f4 : w.asset = .land
  /-- [s7] 원문: "1995년도 개별공시지가에 의하여 이 사건 토지의 가액을 산정한 피고의 조치" -/
  f5 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    baseDate := 19960515
    asset := .land
    method := .supplementary }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C99Du2277
