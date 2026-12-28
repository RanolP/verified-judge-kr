import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2010-02-11 선고 2009구합32833 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2010-02-11_2009구합32833.md` (sha256 `56e16bb902fab296…`).
문장 대장: `docs/med66/ledger/2009구합32833.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2009GuHap32833

namespace I1

/-!
## 쟁점 2009구합32833-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s93] 원문: "의료법 제66조 제1항 제8호의 면허정지 사유가 존재한다고 할 수 없다"

**미증명** (no_facts): 법원은 사무장이 확인을 소홀히 했거나 혹은 스스로 판단해 한 것으로 보인다고 택일로 말하고(s88~s89), 원고가 지시·묵인했다고 인정할 증거가 없다고 했다(s91). 시킨 일이 없다는 확정된 사실이 아니고, 원고에게 책임을 돌릴 사유가 있는지가 바로 다툰 점이다. 원고가 시킨 경우가 아니면 사유가 설 수 없다는 데까지만 증명했다. 이 법원은 감독상 과실도 책임 사유로 보아(s84) 규칙보다 넓다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "피고는 2009. 7. 10. 원고에 대하여" -/
  f1 : w.dispDate = some 20090710
  /-- [s39] 원문: "의료법 제66조 제1항 제8호" -/
  f2 : w.ground = some .other
  /-- [s13] 원문: "소외 1은 2009. 4. 1." -/
  f3 : w.actDate = some 20090401
  /-- [s12] 원문: "이 사건 의원의 원무과 사무장" -/
  f4 : w.actor = some .employee

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : SuspGroundMet w → w.ordered = some true := by
  rintro ⟨h, _⟩
  rcases h with h | h
  · rw [hf.f4] at h; cases h
  · exact h.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20090710
    ground := some .other
    actDate := some 20090401
    actor := some .employee }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2009GuHap32833
