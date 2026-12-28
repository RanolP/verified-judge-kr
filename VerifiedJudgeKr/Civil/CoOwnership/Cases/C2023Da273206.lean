import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2023-12-07 선고 2023다273206 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2023-12-07_2023다273206.md` (sha256 `b92890869d15a935…`).
문장 대장: `docs/coown265/ledger/2023다273206.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2023Da273206

namespace I1

/-!
## 쟁점 2023다273206-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s11] 원문: "이 부분 원심의 판단에 공유물 보존행위에 관한 법리를 오해함으로써 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 순환: SoloOwnShareOnly로 증명하려면 이 청구가 다른 공유자의 지분권을 대외적으로 주장하는 것(solo = assertOthersShare)이라고 옮겨야 하는데, 그것이 다툰 점에 대한 법원의 판단(s10, s11)이다. 규칙에는 원인무효 등기로 자신의 지분이 침해된 공유자만 보존행위로 말소 등을 구할 수 있다는 요건(s9)이 없고, 등기가 다른 공유자의 지분에만 마쳐졌다는 사실을 적을 필드도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지 중 262/280 지분에 관하여 소유권이전등기를 마친 원고" -/
  f1 : w.claimantCoOwner = some true
  /-- [s10] 원문: "262/280 지분에 관하여 소유권이전등기를 마친 원고" -/
  f2 : w.claimantShare = some (.frac 262 280)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 262 280) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2023Da273206
