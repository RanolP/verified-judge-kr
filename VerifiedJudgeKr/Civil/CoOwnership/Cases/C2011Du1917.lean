import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2013-11-21 선고 2011두1917 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-21_2011두1917.md` (sha256 `6a95a9518a8ba17d…`).
문장 대장: `docs/coown265/ledger/2011두1917.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2011Du1917

namespace I1

/-!
## 쟁점 2011두1917-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s23] 원문: "원심의 판단은 정당한 것으로 수긍이 가고, 거기에 상고이유 주장과 같이 공유물분할에 관한 조정이나 그 조정조서의 효력에 관한 법리를 오해하는 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: mediation_needs_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "법원이 그 합의사항을 조서에 기재함으로써 조정(이하 ‘이 사건 조정’이라 한다)이 성립한 사실" -/
  f1 : w.partitionBy = some .mediation
  /-- [s20] 원문: "원고가 이 사건 조정에 따른 소유권이전등기를 하지 아니하고 있던 중" -/
  f2 : w.partitionRegistered = some false

theorem holding (w : World) (hf : Findings w) : StillCoOwned w := by
  exact ⟨Or.inr hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    partitionBy := some .mediation
    partitionRegistered := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2011Du1917
