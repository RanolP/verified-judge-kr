import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2005-11-25 선고 2003두7194 (도로사용변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2005-11-25_2003두7194.md` (sha256 `564ed84af7c09cbe…`).
문장 대장: `docs/stateprop72/ledger/2003두7194.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2003Du7194

namespace I1

/-!
## 쟁점 2003두7194-1 — 검증용(사후 검증)

법원의 결론: 부과한 자에게 부과 권한이 있다
[s16] 원문: "같은 취지의 원심의 판단은 정당하고, 거기에 도로법 제80조의2에 의한 변상금 부과에 관한 법리오해 등의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 부과한 피고(서울특별시 중구청장)가 이 사건 도로의 관리청이라는 사실 구절이 없다. 판결문은 "도로의 관리청은 부지 소유권을 취득하였는지와 관계없이 부과할 수 있다"는 법리와 원심이 정당하다는 판단만 적었다. 그래서 levier = roadAuthority를 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "도로법 제80조의2에 의한 변상금 부과" -/
  f1 : w.regime = .road ∧ w.act = some .levySurcharge
  /-- [s12] 원문: "원고가 도로점용허가를 받지 아니하고 이 사건 도로의 지하 부분 중 일부를 점포와 통로 등으로 점용한 사실" -/
  f2 : w.use = some .direct ∧ w.permit = some .never

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road
    act := some .levySurcharge
    use := some .direct
    permit := some .never }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2003Du7194
