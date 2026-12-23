import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1989-03-14 선고 88누2632 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-03-14_88누2632.md` (sha256 `a560b8d416509d12…`).
문장 대장: `docs/gift45/ledger/88누2632.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C88Nu2632

namespace I2

/-!
## 쟁점 88누2632-2 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s17] 원문: "이를 인정할 만한 증거가 없다는 이유로 받아들이지 아니한 원심조치에 수긍이 가고"

**미증명** (no_facts): 대법원 판결문에는 본문 요건의 인정사실·판단 구절이 없다. 주주명부 등재는 원고 주장을 소개하는 구절('…주주명부에 원고의 이름을 등재하였다는 원고주장') 안에만 나오고, 실제소유자가 명의자와 다르다는 판단, 등재일(증자일)도 없다. 법원이 판단한 것은 일방적 등재라는 원고 주장을 증거 부족으로 배척한 것뿐이어서 ¬ Unilateral w만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이를 인정할 만한 증거가 없다는 이유로 받아들이지 아니한 원심조치에 수긍이 가고" -/
  f1 : w.consent = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Unilateral w := by
  simp [Unilateral, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C88Nu2632
