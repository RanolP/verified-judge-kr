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

**미증명** (no_facts): 관리청의 승인 없이 빌렸다는 구절이 없다(97누8021과 같은 기준). 빌려준 사람에게 권원이 없었다는 사실만으로 어휘의 fromThirdParty를 적으면 구절보다 더 말한다. 결론도 "변상금 전액을 부과한 것은 정당하다"여서 본문 요건보다 넓다. 부분 증명은 서울특별시 소유 토지를 원고가 직접 점유한다는, 다투지 않은 부분만 말한다. 다툰 점(권원 없는 제3자에게서 빌린 직접점유자에게 변상금을 부과할 수 있는지)은 증명하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "지방재정법 제87조 제1항" -/
  f1 : w.regime = .localGov
  /-- [s7] 원문: "환지처분에 의하여 서울특별시가 소유권을 취득한 서울특별시의 공유재산인 사실" -/
  f2 : w.property = some .localOwned
  /-- [s9] 원문: "이 사건 토지의 직접점유자인 원고" -/
  f3 : w.use = some .direct

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ Occupies w := by
  exact ⟨by simp [Covered, hf.f1, hf.f2], by simp [Occupies, hf.f3]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .localGov
    property := some .localOwned
    use := some .direct }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C94Nu4318
