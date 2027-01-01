import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2008-02-29 선고 2006두446 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-02-29_2006두446.md` (sha256 `c5bbaf2a32de6028…`).
문장 대장: `docs/vat6/ledger/2006두446.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2006Du446

namespace I1

/-!
## 쟁점 2006두446-1 — 보정용

법원의 결론: 재화의 공급이 아니다
[s10] 원문: "‘사업의 양도’에 해당한다고 판단"

**미증명** (rule_gap): 다툼은 사업의 양도인지다. 규칙은 승계하지 않은 권리·의무의 전부가 빼도 되는 것일 때만 사업양도를 끌어낸다. 이 판결은 사업시설 일체·영업권·인증권 양도를 '포괄 양도'로 평가했고 임금·퇴직금 채무는 인수하지 않았다. 승계하지 않은 것의 전부를 말하는 문장이 없으며 '포괄 양도' 판단을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "아스콘 공장 부지(토지 2필지 3,772㎡)와 그 지상 건물" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "원고에게 소외 회사 소유의" -/
  f2 : w.actor = some .supplier

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006두446-2 — 보정용

법원의 결론: 재화의 공급이 아니다
[s12] 원문: "예외적으로 재화의 공급으로 볼 수 있는 경우에 해당하지 아니하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "소외 회사가 위 세액을 신고ㆍ납부하지 아니한 이상" -/
  f1 : w.vatCollectedAndPaid = some false

theorem holding (w : World) (hf : Findings w) : ¬ TransferTaxedByOption w := by
  intro h
  have h3 := h.2.2
  simp [hf.f1] at h3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    vatCollectedAndPaid := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C2006Du446
