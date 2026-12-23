import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2010-01-14 선고 2007두23200 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-14_2007두23200.md` (sha256 `25f35cb78929877f…`).
문장 대장: `docs/inh60/ledger/2007두23200.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2007Du23200

namespace I1

/-!
## 쟁점 2007두23200-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s12] 원문: "이 사건 시행령조항에 따라 증여재산의 가액을 평가하여 한 피고의 이 사건 증여세 부과처분이 적법하다고 판단한 것은 정당하고"

**미증명** (no_facts): 대법원은 시행령 제49조 제5항이 무효가 아니라는 점만 판단했다. 증여일(평가기준일), 과세관청이 쓴 유사 재산 가액의 종류·날짜·금액, 그 재산이 유사하다는 판단(similar), 그 가액이 객관적 교환가치를 반영한다는 판단(sound)을 말하는 구절이 판결문에 없다. 시행령 조항의 효력(위임입법의 한계)은 규칙이 다루는 요건도 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s12] 원문: "증여재산의 가액을 평가하여 한 피고의 이 사건 증여세 부과처분" -/
  f2 : w.cause = .gift
  /-- [s12] 원문: "이 사건 시행령조항에 따라 증여재산의 가액을 평가하여 한 피고의 이 사건 증여세 부과처분" -/
  f3 : w.method = .market
  /-- [s12] 원문: "이 사건 시행령조항에 따라 증여재산의 가액을 평가하여 한 피고의 이 사건 증여세 부과처분" -/
  f4 : ∃ e, e ∈ w.used ∧ e.own = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    method := .market
    used := [{ kind := .sale, amount := 0, date := none, own := false }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2007Du23200
