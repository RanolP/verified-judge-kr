import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1996-06-11 선고 96누1160 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1996-06-11_96누1160.md` (sha256 `0d819fd4557af737…`).
문장 대장: `docs/stateprop72/ledger/96누1160.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C96Nu1160

namespace I1

/-!
## 쟁점 96누1160-1 — 검증용(사후 검증)

법원의 결론: 부과 대상이고, 다툰 제외 사유에 해당하지 않는다
[s8] 원문: "원고는 서울특별시나 피고에 대한 관계에서 위 송전철탑 부지 부분에 대한 점유나 사용·수익을 정당화할 법적 지위에 있는 자라고 할 수 없고, 따라서 피고가 그러한 원고에 대하여 지방재정법 제87조 제1항의 규정에 따라 변상금을 부과한 것은 적법하다"

**미증명** (vocab_gap): 순환: 점유를 정당화할 법적 지위가 있는지가 바로 다툰 점이라 ¬ otherJustified를 판단 전제로 받지 않았다. 전 소유자에게서 받은 무상사용 허락·지상권설정 약속이 원시취득한 새 소유자에게 이어지지 않는다는 법리를 사실에서 끌어내는 어휘·규칙이 없다. 점용허가를 받지 않았다는 말은 피고의 처분 이유(s7)로만 나와 permit도 옮기지 않았다. 부분 증명은 서울특별시 소유 토지에 원고의 철탑이 서 있다는, 다투지 않은 부분만 말한다. 다툰 점(전 소유자의 무상사용 허락으로 점유를 정당화할 지위가 있는지)은 증명하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "지방재정법 제87조 제1항의 규정에 따라 변상금을 부과한 것" -/
  f1 : w.regime = .localGov
  /-- [s8] 원문: "이 사건 2필지 토지는 그 통지를 한 때에 그 시설을 관리할 지방자치단체인 서울특별시에 직접 원시적으로 귀속되는 것이고" -/
  f2 : w.property = some .localOwned
  /-- [s7] 원문: "원고 소유의 송전철탑 3기가 사업시행에 지장이 된다는 이유로 이미 택지개발사업 용지로 수용하여 공원개발예정지로 계획되어 있던 이 사건 2필지 토지로 이를 이설시키고" -/
  f3 : w.use = some .ownsStructure
  /-- [s7] 원문: "1991. 4. 1.부터 1994. 2. 28.까지의 기간에 대한 변상금" -/
  f4 : w.useFrom = some 19910401 ∧ w.useTo = some 19940228
  /-- [s7] 원문: "1994. 2. 17. 원고에 대하여" -/
  f5 : w.levyDate = some 19940217
  /-- [s7] 원문: "변상금 11,243,620원을 부과한 사실" -/
  f6 : w.levied = some 11243620

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ Occupies w := by
  exact ⟨by simp [Covered, hf.f1, hf.f2], by simp [Occupies, hf.f3]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .localGov
    property := some .localOwned
    use := some .ownsStructure
    useFrom := some 19910401
    useTo := some 19940228
    levyDate := some 19940217
    levied := some 11243620 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C96Nu1160
