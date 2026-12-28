import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2010-01-14 선고 2009다67429 (소유권말소등기)

원문: precedent-kr `민사/대법원/대법원_2010-01-14_2009다67429.md` (sha256 `b1b320c6ff7b3341…`).
문장 대장: `docs/coown265/ledger/2009다67429.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2009Da67429

namespace I1

/-!
## 쟁점 2009다67429-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s10] 원문: "공유물에 관한 보존행위로서 그 말소를 구할 수는 없는 터이므로"

이 판결이 스스로 세운 법리로 증명함: harmed_owner_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "공유물의 보존행위로서 그 말소를 구한다는 원고의 청구" -/
  f1 : w.solo = some .cancelVoidReg
  /-- [s8] 원문: "망인 소유의 1/3 지분을 1984. 10. 1. 증여받아 사실상 소유하고 있다는 내용의 보증서와 확인서를 발급받아 위 1/3 지분에 관하여 당시 시행중이던 부동산소유권 이전등기 등에 관한 특별조치법 (법률 제7500호, 실효)에 따라 증여를 원인으로 한 피고 명의의 이 사건 소유권이전등기를 마친 사실" -/
  f2 : w.regHitsClaimant = some false

theorem holding (w : World) (hf : Findings w) : SoloNotPreserving w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    solo := some .cancelVoidReg
    regHitsClaimant := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2009Da67429
