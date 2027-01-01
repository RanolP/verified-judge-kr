import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2002-07-26 선고 2001다68839 (전부금)

원문: precedent-kr `민사/대법원/대법원_2002-07-26_2001다68839.md` (sha256 `d8115df46923e641…`).
문장 대장: `docs/seiz246/ledger/2001다68839.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2001Da68839

namespace I1

/-!
## 쟁점 2001다68839-1 — 보정용

법원의 결론: 압류 경합으로 무효가 되지 않는다
[s11] 원문: "원고가 받은 전부명령은 채권의 압류가 경합된 상태에서 발령된 것이 아니어서 무효라고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: co_service, overlap_sum
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "채권자를 소외 1로 하고, 채무자, 제3채무자, 피압류 및 전부채권이 모두 위와 동일한 채권압류 및 전부명령 정본이 1998. 4. 2. 동시에 피고에게 송달되었고" -/
  f1 : w.rivals = [{ kind := .attachment, whole := some false, amount := some 150000000, timing := some .same }]
  /-- [s9] 원문: "이 사건 임차보증금반환채권 중 1억 5,000만 원의 부분으로 한 채권압류 및 전부명령" -/
  f2 : w.seized = some 150000000
  /-- [s9] 원문: "이 사건 임차보증금반환채권 중 1억 5,000만 원의 부분으로 한 채권압류 및 전부명령" -/
  f3 : w.seizedWhole = some false
  /-- [s9] 원문: "피고에게 임차보증금 3억 3,000만 원을 지급한 사실" -/
  f4 : w.claimAmount = some 330000000
  /-- [s9] 원문: "1998. 4. 2. 동시에 피고에게 송달되었고" -/
  f5 : w.servedOn = some 19980402
  /-- [s15] 원문: "채권압류 및 전부명령은 청구채권이 존재하지 아니하여 무효라고 주장한 데 대하여" -/
  f6 : Objection.execClaimGone ∈ w.objections
  /-- [s13] 원문: "원고의 전부명령이 채권의 압류가 경합된 상태에서 발령된 것으로서 무효라는 피고의 주장" -/
  f7 : Objection.overlap ∈ w.objections
  /-- [s9] 원문: "1억 5,000만 원의 부분으로 한 채권압류 및 전부명령" -/
  f8 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : NoOverlap w := by
  refine ⟨by simp [hf.f1], Or.inr (Or.inr ⟨?_, by simp [hf.f3], by simp [hf.f1], _, _, hf.f4, hf.f2, ?_⟩)⟩
  · intro r hr
    simp [hf.f1] at hr
    subst hr
    exact Or.inr ⟨by simp [Rival.live, Rival.arrived, Rival.lapsed], rfl, by simp, _, rfl⟩
  · simp [hf.f1, liveSum, Rival.live, Rival.arrived, Rival.lapsed]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    servedOn := some 19980402
    seized := some 150000000
    seizedWhole := some false
    claimAmount := some 330000000
    rivals := [{ kind := .attachment, whole := some false, amount := some 150000000, timing := some .same }]
    objections := [.overlap, .execClaimGone] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2001Da68839
