import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2009-10-29 선고 2007도10735 (정보통신망이용촉진및정보보호등에관한법률위반·저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2009-10-29_2007도10735.md` (sha256 `1f66f408fcb6f0d6…`).
문장 대장: `docs/copyright/ledger/2007도10735.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2007Do10735

namespace I2

/-!
## 쟁점 2007도10735-2 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s19] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있다"

**미증명** (rule_gap): 다툼은 기술적 보호조치 무력화 행위(구법 제92조 제2항)인지다. 조문 요건인 "무력화하는 것을 주된 목적"은 원심의 결론 판단이고, 장착 사실에서 그 목적을 끌어내는 일반 법리가 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위성방송수신기에 장착한 행위" -/
  f1 : w.installedDecryptionPatch

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    installedDecryptionPatch := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2007Do10735
