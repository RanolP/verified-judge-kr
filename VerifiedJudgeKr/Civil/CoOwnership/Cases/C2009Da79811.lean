import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2010-02-25 선고 2009다79811 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2010-02-25_2009다79811.md` (sha256 `11f8a507d9f2a84e…`).
문장 대장: `docs/coown265/ledger/2009다79811.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2009Da79811

namespace I1

/-!
## 쟁점 2009다79811-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s16] 원문: "이러한 원심의 판단에는 공유물분할에 관한 법리를 오해한 위법이 있고"

**미증명** (rule_gap): 규칙(MethodUnlawful)은 분할을 구하는 공유자가 공유로 남기를 원하지 않는다는 인정(consentsToRemain = some false)을 따로 요구한다. 이 판결은 원고가 남는 데 반대했다고 인정하지 않았고, 분할을 청구한 공유자에 대해서는 그 지분 한도에서 공유관계를 모두 해소해야 한다는 법리(s13)만으로 위법하다고 했다. 분할을 청구한 사실을 '동의하지 않았다'로 읽으면 구절보다 더 말하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "판시 (가)부분 27,734㎡는 피고 소유로 하고 나머지 (다)부분 700㎡는 종전 지분의 비율로 원·피고 공유로 분할한다" -/
  f1 : w.method = some .inKind
  /-- [s16] 원문: "나머지 (다)부분 700㎡는 종전 지분의 비율로 원·피고 공유로 분할한다" -/
  f2 : w.leavesClaimantCoOwned = some true
  /-- [s15] 원문: "원·피고의 공유이고" -/
  f3 : w.claimantCoOwner = some true
  /-- [s15] 원문: "분할의 방법에 관하여 협의가 성립되지 아니하자" -/
  f4 : w.agreementReached = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (w.method = some .inKind ∨ w.method = some .compensation) ∧ w.leavesClaimantCoOwned = some true := by
  exact ⟨Or.inl hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .inKind
    leavesClaimantCoOwned := some true
    claimantCoOwner := some true
    agreementReached := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2009Da79811
