import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2008-12-24 선고 2008다65396 (전세권설정등기말소등)

원문: precedent-kr `민사/대법원/대법원_2008-12-24_2008다65396.md` (sha256 `737bac278a69acb8…`).
문장 대장: `docs/seiz246/ledger/2008다65396.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2008Da65396

namespace I1

/-!
## 쟁점 2008다65396-1 — 보정용

법원의 결론: 압류 경합으로 무효가 되지 않는다
[s20] 원문: "형식상 압류의 경합이 발생하였는지 여부와 상관없이 유효하다고 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: priority
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "주식회사 경남은행은 2001. 2. 21. 위 저당권에 기하여 전세금반환채권 전부에 대하여 채권압류 및 전부명령을 받았는데" -/
  f1 : w.priority = some true
  /-- [s15] 원문: "전세금반환채권 전부에 대하여 채권압류 및 전부명령을 받았는데" -/
  f2 : w.seizedWhole = some true
  /-- [s15] 원문: "피고는 위 각 전세금부채권에 관하여 2001. 2. 20.자 가압류결정을 받아" -/
  f3 : w.rivals = [{ kind := .provisional }]
  /-- [s15] 원문: "채권압류 및 전부명령을 받았는데" -/
  f4 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : NoOverlap w := by
  exact ⟨by simp [hf.f3], Or.inl ⟨hf.f1, by simp [hf.f3]⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    priority := some true
    seizedWhole := some true
    rivals := [{ kind := .provisional }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2008Da65396
