import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2003-12-11 선고 2002두4761 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-12-11_2002두4761.md` (sha256 `bfa5cec688d013b7…`).
문장 대장: `docs/vat17/ledger/2002두4761.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2002Du4761

namespace I1

/-!
## 쟁점 2002두4761-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s10] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: wrong_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "일원의 항만시설에 대한 관리권" -/
  f1 : w.noMovement = some true
  /-- [s9] 원문: "경기벌크는 그 변경등록 무렵 이 사건 관리권에 관한 권리 일체를 이전 받아 항만운송사업을 영위하면서 하역운송료 등의 수입을 올린 점" -/
  f2 : w.usablePeriod = some 19932
  /-- [s9] 원문: "이 사건 관리권을 경기벌크에 공급하였다 하여 같은 날짜를 작성연월일로 하고, 그 평가액에 제 비용 등을 합친 6,527,170,860원을 공급가액으로 한 세금계산서(이하 '이 사건 세금계산서'라 한다)를 작성한 후 이를 경기벌크에 교부한 사실" -/
  f3 : w.issuedPeriod = some 19942
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.specialTiming = none
  /-- [s9] 원문: "경기화학은 1994. 7. 26. 이 사건 관리권을 경기벌크에 공급하였다 하여" -/
  f5 : w.issuedByNext10th = some false

theorem holding (w : World) (hf : Findings w) : WrongUsablePeriod w := by
  exact ⟨hf.f1, by simp [hf.f4], by simp [hf.f5], 19932, 19942, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noMovement := some true
    usablePeriod := some 19932
    issuedPeriod := some 19942
    issuedByNext10th := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2002Du4761
