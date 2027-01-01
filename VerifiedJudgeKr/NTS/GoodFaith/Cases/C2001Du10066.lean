import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2002-09-24 선고 2001두10066 (결손처분취소처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-09-24_2001두10066.md` (sha256 `7935ef2cabbd1f3c…`).
문장 대장: `docs/nts15/ledger/2001두10066.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2001Du10066

namespace I1

/-!
## 쟁점 2001두10066-1 — 보정용

법원의 결론: 원칙 위반이다
[s12] 원문: "구 국세징수법 제86조 제2항의 규정에 반하여 위법하다"

이 판결이 스스로 세운 법리로 증명함: writeoff_revocation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 국세징수법이 시행중이던 1998. 6. 26. 제1차 결손처분이 행해진" -/
  f1 : w.writeoffOn = some 19980626
  /-- [s12] 원문: "제1차 결손처분이 있은 후 원고에게 사업소득이 발생하였다는 이유로 행해진 이 사건 취소처분" -/
  f2 : w.revokedForNewProperty = some true

theorem holding (w : World) (hf : Findings w) : WriteoffRevocationBreach w := by
  exact ⟨⟨_, hf.f1, by decide, by decide⟩, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    writeoffOn := some 19980626
    revokedForNewProperty := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2001Du10066
