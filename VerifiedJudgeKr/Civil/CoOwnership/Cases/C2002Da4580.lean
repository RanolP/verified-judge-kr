import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2002-04-12 선고 2002다4580 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2002-04-12_2002다4580.md` (sha256 `465739c508f8b308…`).
문장 대장: `docs/coown265/ledger/2002다4580.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2002Da4580

namespace I1

/-!
## 쟁점 2002다4580-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s9] 원문: "이 사건 건물에 대하여 경매를 통한 대금분할을 명한 조치는 정당한 것으로 수긍이 되고"

**미증명** (other): 순환: 현물분할이 부적당한지가 상고이유로 다툰 바로 그 점이어서 w.inKindImpracticable을 받으면 결론을 받는 것과 같다. 근거가 된 개별 사정(층별 효용가치의 차이, 1·2층 귀속의 대립, 근저당권으로 복잡해지는 보상관계)에서 이를 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 건물의 3분의 2 지분권자인 원고" -/
  f1 : w.claimantCoOwner = some true
  /-- [s11] 원문: "이 사건 건물의 3분의 2 지분권자인 원고" -/
  f2 : w.claimantShare = some (.frac 2 3)
  /-- [s9] 원문: "경매를 통한 대금분할을 명한 조치" -/
  f3 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 2 3)
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002다4580-2 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s11] 원문: "공유물이 아닌 이 사건 대지에 대하여까지 경매를 명한 원심판결에는 민법 제269조 소정의 공유물 분할의 대상에 관한 법리를 오해한 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 건물의 3분의 2 지분권자인 원고" -/
  f1 : w.claimantCoOwner = some true
  /-- [s11] 원문: "이 사건 건물의 3분의 2 지분권자인 원고" -/
  f2 : w.claimantShare = some (.frac 2 3)
  /-- [s11] 원문: "이 사건 대지에 대하여까지 경매를 명한 원심판결" -/
  f3 : w.method = some .auction
  /-- [s11] 원문: "공유물이 아닌 이 사건 대지에 대하여까지 경매를 명한" -/
  f4 : w.nonCommonIncluded = some true

theorem holding (w : World) (hf : Findings w) : BeyondCommon w := by
  exact ⟨hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 2 3)
    method := some .auction
    nonCommonIncluded := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2002Da4580
