import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1996-08-23 선고 96누3951 (변상금부과처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_1996-08-23_96누3951.md` (sha256 `7c960c7f89bad65a…`).
문장 대장: `docs/stateprop72/ledger/96누3951.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C96Nu3951

namespace I1

/-!
## 쟁점 96누3951-1 — 검증용(사후 검증)

법원의 결론: 다툰 예외 사유에 해당하지 않는다
[s12] 원문: "원심의 위 인정·판단은 모두 수긍이 가고"

**미증명** (vocab_gap): 순환: 피고가 재해대책 차원에서 토지를 쓰게 했는지가 바로 다툰 점이다. "사용하도록 허가하였다고 볼 수는 없다"를 letByGov = some false로 받으면 결론을 전제로 받는 것이다. 밑에 있는 사실(수방공사를 먼저 하게 하려고 착공신고서를 미리 처리해 줌)을 옮길 어휘가 없다. 부분 증명은 시유지를 원고가 직접 점유한다는, 다투지 않은 부분만 말한다. 다툰 점(재해대책 등 불가피한 사유로 쓰게 한 경우인지)은 증명하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 지방재정법(1994. 12. 22. 법률 제4795호로 개정되기 전의 것) 제87조 제1항 제2호" -/
  f1 : w.regime = .localGov
  /-- [s12] 원문: "시유지인 이 사건 토지" -/
  f2 : w.property = some .localOwned
  /-- [s19] 원문: "원고 조합은 이 사건 토지 상에 아파트 건축공사를 착수한 1992. 7. 20.경부터 위 토지를 점유하게 되었다" -/
  f3 : w.use = some .direct
  /-- [s12] 원문: "이 사건 토지의 관리·처분에 관한 사항을 위임받은 피고" -/
  f4 : w.levier = some .delegated

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ Occupies w := by
  refine ⟨?_, ?_⟩
  · simp [Covered, hf.f1, hf.f2]
  · simp [Occupies, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .localGov
    property := some .localOwned
    use := some .direct
    levier := some .delegated }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96누3951-2 — 검증용(사후 검증)

법원의 결론: 규칙이 다루지 않는 결론
[s19] 원문: "원고가 이 사건 토지를 점유할 당시의 그 토지의 현황이 임야이었음을 전제로 하는 소론은 나아가 살펴볼 필요 없이 이유 없다"

**미증명** (no_facts): 부과할 때 재산가액을 어느 상태(지목·이용상황)로 평가했는지(valuedOn)와 재산가액을 정한 때(valuedDate)를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m5] 원문: "구 지방재정법(1994. 12. 22. 법률 제4795호로 개정되기 전의 것) 제87호 제1항" -/
  f1 : w.regime = .localGov
  /-- [s12] 원문: "시유지인 이 사건 토지" -/
  f2 : w.property = some .localOwned

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .localGov
    property := some .localOwned }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Property.StateUse.Cases.C96Nu3951
