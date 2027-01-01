import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 1987-11-10 선고 87누607 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-11-10_87누607.md` (sha256 `f91c9dc2ad774837…`).
문장 대장: `docs/nts22/ledger/87누607.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C87Nu607

namespace I1

/-!
## 쟁점 87누607-1 — hold-out(사후 검증)

법원의 결론: 납세자의 주장을 배척한다
[s11] 원문: "증여에 의한 재산취득이라는 과세원인이 처음부터 발생하지 아니한 것으로 보아야 한다고 판단한 것은 증여세납세의무의 성립에 관한 법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: rescission_no_effect
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1983.12.31 부동산소유권이전등기등에관한특별조치법에 의거 1972.1.15자 증여를 원인으로 하여 원고앞으로 소유권이전등기를 경료" -/
  f1 : w.acquiredOn = some 19831231
  /-- [s8] 원문: "1984.1.15 위 등기원인인 증여계약을 합의해제" -/
  f2 : w.rescindedOn = some 19840115

theorem holding (w : World) (hf : Findings w) : GiftClaimSurvivesRescission w := by
  exact ⟨19831231, 19840115, hf.f1, hf.f2, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquiredOn := some 19831231
    rescindedOn := some 19840115 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C87Nu607
