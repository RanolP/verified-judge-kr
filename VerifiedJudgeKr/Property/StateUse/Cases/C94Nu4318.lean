import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1994-10-25 선고 94누4318 (체비지변상금조정부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-10-25_94누4318.md` (sha256 `874616ce72d5368e…`).
문장 대장: `docs/stateprop72/ledger/94누4318.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C94Nu4318

namespace I1

/-!
## 쟁점 94누4318-1 — 검증용(사후 검증)

법원의 결론: 무단점유자로서 변상금 부과 대상의 본문 요건에 해당한다
[s9] 원문: "피고가 이 사건 토지의 직접점유자인 원고에게 변상금 전액을 부과한 것은 정당하다 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: third_party_no_effect
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "지방재정법 제87조 제1항" -/
  f1 : w.regime = .localGov
  /-- [s7] 원문: "환지처분에 의하여 서울특별시가 소유권을 취득한 서울특별시의 공유재산인 사실" -/
  f2 : w.property = some .localOwned
  /-- [s7] 원문: "원고가 이 사건 토지를 점용하게 된 사실" -/
  f3 : w.use = some .direct
  /-- [s7] 원문: "점유할 아무런 권원이 없음에도 불구하고 1991.1.30. 원고에게 이 사건 토지 및 이에 인접한 건물 등을 임대보증금 35,000,000원, 월 임료 700,000원, 기간은 2년으로 정하여 임대함으로써" -/
  f4 : w.permit = some .fromThirdParty

theorem holding (w : World) (hf : Findings w) : Liable w := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Covered, hf.f1, hf.f2]
  · simp [Occupies, hf.f3]
  · simp [Unpermitted, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .localGov
    property := some .localOwned
    use := some .direct
    permit := some .fromThirdParty }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C94Nu4318
