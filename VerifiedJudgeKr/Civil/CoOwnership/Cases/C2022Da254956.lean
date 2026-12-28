import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2023-02-23 선고 2022다254956 (부당이득)

원문: precedent-kr `민사/대법원/대법원_2023-02-23_2022다254956.md` (sha256 `5c07b8e124ce491e…`).
문장 대장: `docs/coown265/ledger/2022다254956.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2022Da254956

namespace I1

/-!
## 쟁점 2022다254956-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s17] 원문: "그 건물 지분비율에 상당하는 토지 지분 부분 역시 다른 토지 공유자들에 대하여 부당이득을 하고 있다고 보아야 한다"

**미증명** (rule_gap): 다툰 점은 피고가 자기 지분비율에 상당하는 면적 범위 안에서 쓴 부분도 부당이득인지다(s17, s19). 그 법리(s16)를 말하는 목표가 없고, 공통 요건인 GainElements는 그 범위를 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고 1은 13,222/253,200 지분을" -/
  f1 : w.claimantCoOwner = some true
  /-- [s9] 원문: "피고는 66,115/1,266,000 지분을" -/
  f2 : w.party = some .coOwner
  /-- [s9] 원문: "피고는 66,115/1,266,000 지분을" -/
  f3 : w.backingShare = some (.frac 66115 1266000)
  /-- [s17] 원문: "이 사건 건물의 지분을 소유하면서 이 사건 토지를 배타적으로 사용하고 있으므로" -/
  f4 : w.exclusive = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.exclusive = some true ∧ w.party = some .coOwner := by
  exact ⟨hf.f4, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner
    backingShare := some (.frac 66115 1266000)
    exclusive := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2022Da254956
