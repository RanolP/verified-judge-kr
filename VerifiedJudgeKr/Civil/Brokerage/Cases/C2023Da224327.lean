import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2023-08-31 선고 2023다224327 (보증금반환[신탁된 부동산의 임대차계약을 중개하는 공인중개사의 주의의무가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2023-08-31_2023다224327.md` (sha256 `2c0b99991fc57dc3…`).
문장 대장: `docs/broker33/ledger/2023다224327.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2023Da224327

namespace I1

/-!
## 쟁점 2023다224327-1 — 검증용(사후 검증)

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s17] 원문: "공인중개사로서의 주의의무를 다하지 않은 과실이 있고"

**미증명** (no_facts): 법원은 신탁의 법적 의미와 효과를 "성실하고 정확하게 설명하였다고 볼 자료는 없다"고만 했고, 설명하지 않았다고 인정하지는 않았다(결론도 "볼 여지가 있다"이고 심리미진으로 파기환송). explained = some false나 investigated = some false는 구절보다 더 말하는 것이고, 그 점이 바로 다툼이다. 신탁관계가 설명할 사항이고, 조사·설명하지 않았으면 의무 위반이라는 점은 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 건물의 소유자가 ○○종합건설이 아닌 아시아신탁으로서" -/
  f1 : w.item = some .rights
  /-- [s16] 원문: "특히 임차인에게는 임대차관계 종료 시에 임대차보증금을 반환받는 것이 매우 큰 관심사이자 그 반환을 받지 못할 위험 유무가 계약 체결 여부를 결정하는 중요한 요소이므로, 피고 1이 이 사건 건물의 권리관계에 관하여 성실하고 정확하게 설명하였다면 원고가 ○○종합건설과 임대차계약을 체결하지 않았거나" -/
  f2 : w.clientSide = some .acquirer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DutyItem w ∧ (w.explained = some false ∨ w.investigated = some false → ExplanationBreach w) := by
  have h : DutyItem w := by simp [DutyItem, hf.f1]
  exact ⟨h, fun e => ⟨h, hf.f2, e.elim Or.inl (fun x => Or.inr (Or.inl x))⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .rights
    clientSide := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023다224327-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "거래당사자에게 재산상의 손해를 발생하게 한 때에 해당한다고 볼 여지가 있다"

**미증명** (court_undetermined): 손해배상책임(공제금 지급책임)은 "볼 여지가 있다"고만 하고 필요한 심리를 다하지 않았다며 파기환송했다. 신탁등기 말소 없이 보증금을 먼저 준 사정으로 인과관계가 단절되지는 않는다고만 판단했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 건물의 소유자가 ○○종합건설이 아닌 아시아신탁으로서" -/
  f1 : w.item = some .rights
  /-- [s16] 원문: "특히 임차인에게는 임대차관계 종료 시에 임대차보증금을 반환받는 것이 매우 큰 관심사이자 그 반환을 받지 못할 위험 유무가 계약 체결 여부를 결정하는 중요한 요소이므로, 피고 1이 이 사건 건물의 권리관계에 관하여 성실하고 정확하게 설명하였다면 원고가 ○○종합건설과 임대차계약을 체결하지 않았거나" -/
  f2 : w.clientSide = some .acquirer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .rights
    clientSide := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2023Da224327
