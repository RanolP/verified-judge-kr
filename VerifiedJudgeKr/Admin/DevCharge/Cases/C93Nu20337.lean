import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1993-12-24 선고 93누20337 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-12-24_93누20337.md` (sha256 `758350c300e21812…`).
문장 대장: `docs/devcharge5/ledger/93누20337.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C93Nu20337

namespace I1

/-!
## 쟁점 93누20337-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖췄다(또는 다툰 요건을 갖췄다)
[s10] 원문: "원고가 행한 위 토지형질변경사업이 그 규모에 있어 개발부담금의 부과대상이 되는 사업에 해당한다고 본 원심의 판단은 앞서 본 위 견해에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: joint_total
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 임야를 공장용부지로 조성하는 토지형질변경사업에 대하여 개발부담금을 부과하였는바" -/
  f1 : w.kind = some .landForming
  /-- [s13] 원문: "도시계획법 제4조에 의하여 토지형질변경허가를 받아" -/
  f2 : w.landPermit = some true
  /-- [s10] 원문: "이 사건 임야를 공장부지로 조성하는 토지형질변경사업을 시행한 사실" -/
  f3 : w.landWork = some true
  /-- [s13] 원문: "1991.5.9. 도시계획법 제4조에 의하여 토지형질변경허가를 받아" -/
  f4 : w.permitDate = some 19910509
  /-- [s10] 원문: "공장부지로 형질변경된 위 4,079㎡" -/
  f5 : w.permitArea = some 407900
  /-- [s13] 원문: "1991.5.9. 도시계획법 제4조에 의하여 토지형질변경허가를 받아 같은 달 11. 그 시행에 착수한 이 사건" -/
  f6 : w.doneBeforeAct ≠ some true
  /-- [s13] 원문: "1991.5.9. 도시계획법 제4조에 의하여 토지형질변경허가를 받아 같은 달 11. 그 시행에 착수한 이 사건" -/
  f9 : w.usedBeforeAct ≠ some true

theorem holding (w : World) (hf : Findings w) : Covered w := by
  refine ⟨by simp [KindMet, hf.f1, hf.f2, hf.f3], ?_, Or.inr ⟨19910509, hf.f4, by decide⟩, by simp [FinishedBeforeAct, hf.f6, hf.f9], by simp [hf.f1]⟩
  exact ⟨330000, 407900, ⟨19910509, hf.f4, Or.inl ⟨by decide, rfl⟩⟩, by simp [baseArea, hf.f1, hf.f5], Or.inl (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landForming
    landPermit := some true
    landWork := some true
    permitDate := some 19910509
    permitArea := some 407900 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C93Nu20337
