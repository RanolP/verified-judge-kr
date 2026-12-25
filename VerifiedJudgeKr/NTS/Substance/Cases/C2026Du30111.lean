import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2026-07-16 선고 2026두30111 (법인세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2026-07-16_2026두30111.md` (sha256 `5b792ef0f9f1da06…`).
문장 대장: `docs/nts14/ledger/2026두30111.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2026Du30111

namespace I3

/-!
## 쟁점 2026두30111-3 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s40] 원문: "원심의 판단에 상고이유 주장과 같이 실질과세의 원칙에 관한 법리를 오해"

**미증명** (rule_gap): 과세대상이 소외인에게 실질 귀속되었는지가 다툼이다. 요건(지배·관리 능력, 실질 지배, 회피 목적)이 부정된다는 판단 없이 명의자 귀속을 정하는 규칙이 없고, "유출 사정만으로는 귀속 아님"은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2008. 6. 초순경" -/
  f1 : w.date = some 20080601
  /-- [s11] 원문: "이 사건 요양병원을 실질적으로 운영하였다" -/
  f2 : .behind ∈ w.operated
  /-- [s10] 원문: "개설하여 운영하고 있다" -/
  f3 : .holder ∈ w.titled

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.behind],
    titled := [.holder],
    date := some 20080601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Substance.Cases.C2026Du30111
