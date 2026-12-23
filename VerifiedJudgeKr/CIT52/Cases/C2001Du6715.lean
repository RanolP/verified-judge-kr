import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2002-05-31 선고 2001두6715 (갑근세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-05-31_2001두6715.md` (sha256 `30e13d66bd962220…`).
문장 대장: `docs/cit52/ledger/2001두6715.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2001Du6715

namespace I1

/-!
## 쟁점 2001두6715-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s10] 원문: "위 주식의 시가를 평가기준일 당일의 증권거래소의 종가로 본 것은 정당하고"

**미증명** (no_facts): 판결문에 주식의 매입가액과 평가기준일 종가의 수치가 없어 시가 초과(Above w)를 끌어낼 수 없고, 경제적 합리성이 없다(¬ w.rational)는 판단을 말하는 구절도 없다. 대법원은 상장주식 시가를 거래일 종가(기세 포함)로 본다는 법리와 매매일자 인정의 당부만 판단했다. 특수관계는 '특수관계자인 소외 1 및 소외 2'라는 말뿐이라 판단으로 받았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조" -/
  f2 : w.decreeBefore = some 15970
  /-- [s10] 원문: "소외 1 및 소외 2로부터 위 주식을 고가로 매입한 것인지 여부" -/
  f3 : w.form = .purchase
  /-- [s15] 원문: "이 사건 주식들의 매매일자를 1997. 12. 23.로 인정한 조치는 정당하고" -/
  f4 : w.actDate = 19971223
  /-- [s17] 원문: "이 사건 주식들의 시가를 증권거래소의 종가에 의하여 인정할 수 있음" -/
  f5 : w.asset = .listedShare

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고가 특수관계자인 소외 1 및 소외 2로부터" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .purchase
    actDate := 19971223
    asset := .listedShare
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2001Du6715
