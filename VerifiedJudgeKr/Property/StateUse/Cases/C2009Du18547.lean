import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2010-04-29 선고 2009두18547 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2010-04-29_2009두18547.md` (sha256 `2a16d34c32ea18e1…`).
문장 대장: `docs/stateprop72/ledger/2009두18547.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2009Du18547

namespace I1

/-!
## 쟁점 2009두18547-1 — 검증용(사후 검증)

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s16] 원문: "이 사건 변상금부과처분을 할 당시까지는 원고가 그에 대한 사용·수익을 정당화 할 수 있는 법적 지위를 가지고 있었다고 봄이 상당하다"

**미증명** (vocab_gap): 순환: 점용을 정당화할 법적 지위가 있는지가 바로 다툰 점이어서 otherJustified를 판단 전제로 받을 수 없다. 바탕 사실(실시계획에 매설계획이 들어 있었고 피고가 협의했으며, 매설은 법령상 의무였고 계속 점용이 예정되어 있었으며, 관리권 이관 뒤 오래 부과하지 않았다)을 옮길 Ground 생성자가 없다. 소유권 취득이 예정된 사안이 아니어서 permitDeemed도 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "구 도로법(2008. 3. 21. 법률 제8976호로 전부 개정되기 전의 것) 제80조의2" -/
  f1 : w.regime = .road
  /-- [s15] 원문: "원고의 전력관 매설 공사는 주택법 규정에 의해 법령상 부여된 의무로서 이행된 것이고, 그 시설의 성격상 전력관 설치 이후에도 이를 유지·관리하기 위해" -/
  f2 : w.use = some .ownsStructure
  /-- [s15] 원문: "이 사건 도로에 대한 관리권이 1999. 12. 31. 피고에게 이관된" -/
  f3 : w.levier = some .roadAuthority
  /-- [s15] 원문: "2006. 12. 22.에 이 사건 변상금을 부과하기에 이른" -/
  f4 : w.levyDate = some 20061222

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road
    use := some .ownsStructure
    levier := some .roadAuthority
    levyDate := some 20061222 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2009Du18547
