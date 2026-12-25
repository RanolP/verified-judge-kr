import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1990-10-23 선고 89누6426 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-23_89누6426.md` (sha256 `9bdfc3a2268f3c01…`).
문장 대장: `docs/cit40/ledger/89누6426.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C89Nu6426

namespace I1

/-!
## 쟁점 89누6426-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s10] 원문: "1984. 사업년도에 손금부인하고 익금가산한 데에 잘못이 없다고 판단한 조치는 정당"

이 판결이 스스로 세운 법리로 증명함: extinctLoss
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "압수물인 참깨, 식용유 등에 관하여 몰수판결이 선고되어 확정" -/
  f1 : w.item = Item.lossExtinct
  /-- [s9] 원문: "1984. 사업년도 개시일(같은 해 4.1.) 이전인 같은 해 3.15." -/
  f2 : w.extinct = some 19840315
  /-- [s9] 원문: "1984. 사업년도 개시일(같은 해 4.1.)" -/
  f3 : w.yStart = some 19840401
  /-- [s10] 원문: "1984. 사업년도에 손금부인하고 익금가산" -/
  f4 : w.disp = false

theorem holding (w : World) (hf : Findings w) : Upheld w := by
  exact Or.inr ⟨hf.f4, Or.inl ⟨19840315, Ref.lossExtinct _ hf.f1 hf.f2, Or.inl ⟨_, hf.f3, by decide⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.lossExtinct
    extinct := some 19840315
    yStart := some 19840401
    disp := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C89Nu6426
