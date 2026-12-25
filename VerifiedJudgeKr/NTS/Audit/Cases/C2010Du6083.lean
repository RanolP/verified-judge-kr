import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2011-01-27 선고 2010두6083 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-27_2010두6083.md` (sha256 `5508ccf818883576…`).
문장 대장: `docs/nts81/ledger/2010두6083.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2010Du6083

namespace I1

/-!
## 쟁점 2010두6083-1 — 보정용

법원의 결론: 주장된 사유로는 위법하지 않다
[s11] 원문: "2차 세무조사가 위법한지 여부와 상관없이 적법하다고 할 것이므로"

**미증명** (other): 이 부분(공통매입세액 불공제)이 적법한 근거는 '2차 세무조사와는 무관하게 당초 경정처분의 오류를 경정한 것뿐'이라는 판단 하나다(s11). 이를 basedOnAudit = false로 받으면 전제 하나가 곧 결론이 되어 증명으로 세지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2006. 9. 4.부터 9. 13.까지" -/
  f1 : ∃ d, w.auditStart = some d ∧ 20060904 ≤ d
  /-- [s10] 원문: "최초 세무조사" -/
  f2 : w.priorFormalAudit = true
  /-- [s10] 원문: "분양수입금액 732,280,000원의 신고를 누락하고" -/
  f3 : w.priorCollected = some true
  /-- [s10] 원문: "이하 ‘2차 세무조사’라 한다" -/
  f4 : w.laterFormalAudit = true
  /-- [s10] 원문: "2003년 제1기분 부가가치세 27,268,580원" -/
  f5 : w.dispTax = .vat
  /-- [s10] 원문: "2003년 제1기분 부가가치세 27,907,290원" -/
  f6 : (Tax.vat, 20031) ∈ w.priorScope
  /-- [s10] 원문: "공제받았고(2003년 제1, 2기)" -/
  f7 : (Tax.vat, 20031) ∈ w.laterScope

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    auditStart := some 20060904
    priorFormalAudit := true
    priorCollected := some true
    laterFormalAudit := true
    dispTax := .vat
    priorScope := [(.vat, 20031)]
    laterScope := [(.vat, 20031)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두6083-2 — 보정용

법원의 결론: 그 처분(조사결정)은 위법하다
[s13] 원문: "원심판결에는 재조사금지에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있고"

이 판결이 스스로 세운 법리로 증명함: prior_material
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2006. 9. 4.부터 9. 13.까지" -/
  f1 : ∃ d, w.auditStart = some d ∧ 20060904 ≤ d
  /-- [s10] 원문: "원고가 분양수입금액 732,280,000원의 신고를 누락하고 필요경비에 11,437,000원을 과다산입한 사실을 밝혀내어" -/
  f2 : w.priorCollected = some true
  /-- [s10] 원문: "개인통합조사(이하 ‘최초 세무조사’라 한다)를 실시하였고" -/
  f3 : w.priorFormalAudit = true
  /-- [s10] 원문: "개인통합조사(이하 ‘2차 세무조사’라 한다)를 실시하였고" -/
  f4 : w.laterFormalAudit = true
  /-- [s10] 원문: "피고는 위 통보에 따라 다시 2006. 12. 7. 원고에게" -/
  f5 : w.basedOnAudit = true
  /-- [s12] 원문: "2003년 제2기분 부가가치세 중 그 나머지 부분" -/
  f6 : w.dispTax = .vat
  /-- [s10] 원문: "이에 피고는 원고에 대하여 2003년 제1기분 부가가치세 27,907,290원, 2003년 제2기분 부가가치세 37,991,150원" -/
  f7 : (Tax.vat, 20032) ∈ w.priorScope
  /-- [s10] 원문: "소외인으로부터 수취한 세금계산서(2003년 제2기, 2004년 제2기)" -/
  f8 : (Tax.vat, 20032) ∈ w.laterScope
  /-- [s12] 원문: "달리 ‘조세탈루의 혐의를 인정할 만한 명백한 자료’가 새로 밝혀졌다는 등의 사정은 알아볼 수 없으므로" -/
  f9 : w.reauditRaised = some [.clearMaterial]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "최초 세무조사에서 획득한 자료만에 의하여 원고가 분양대행수수료를 과다계상한 혐의" -/
  a1 : w.materialOnlyPrior

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ReauditDefect w := by
  refine ⟨⟨?_, ⟨hf.f2, Or.inl hf.f3⟩, ?_, ?_⟩, Or.inl hf.f4, hf.f5⟩
  · obtain ⟨d, hd, h⟩ := hf.f1
    exact ⟨d, hd, Nat.le_trans (by decide) h⟩
  · exact Or.inl ⟨20032, by rw [hf.f6]; exact hf.f7, by rw [hf.f6]; exact hf.f8⟩
  · rintro ⟨l, hl, g, hg, he⟩
    rw [hf.f9] at hl
    cases hl
    simp at hg
    subst hg
    exact he.2 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispTax := .vat
    auditStart := some 20060904
    priorCollected := some true
    priorFormalAudit := true
    laterFormalAudit := true
    basedOnAudit := true
    priorScope := [(.vat, 20032)]
    laterScope := [(.vat, 20032)]
    reauditRaised := some [.clearMaterial]
    materialOnlyPrior := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS81.Cases.C2010Du6083
