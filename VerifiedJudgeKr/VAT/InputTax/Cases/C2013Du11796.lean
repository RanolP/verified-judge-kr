import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2013-11-14 선고 2013두11796 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-14_2013두11796.md` (sha256 `e631de418d231c41…`).
문장 대장: `docs/vat17/ledger/2013두11796.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2013Du11796

namespace I1

/-!
## 쟁점 2013두11796-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s14] 원문: "위와 같은 원심의 판단은 앞에서 본 규정과 법리에 기초한 것으로 보이고"

이 판결이 스스로 세운 법리로 증명함: import_office
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "를 수입하면서 지점 명의로 수입절차를 진행하고" -/
  f1 : w.imported = some true
  /-- [s12] 원문: "본점에서 이 사건 MMA에 대한 구매계약을 체결하고" -/
  f2 : w.importContractBy = some .main
  /-- [s12] 원문: "그 대금을 모두 지급하였으며" -/
  f3 : w.importPriceBy = some .main
  /-- [s12] 원문: "수입 후 지점을 거치지 아니하고 바로 본점이 임차한 화학물질 저장고에 보관되었다가 본점의 출고지시에 따라 본점의 거래처 등에 운송된 사실" -/
  f4 : w.importSoldBy = some .main
  /-- [s13] 원문: "이 사건 각 수입세금계산서에는 지점의 등록번호가 기재되어 있으므로" -/
  f5 : w.numberOffice = some .second
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.byMistake = none

theorem holding (w : World) (hf : Findings w) : WrongImportOffice w := by
  exact ⟨hf.f1, by simp [MistakeExcused, hf.f6], .main, .second, hf.f2, hf.f3, hf.f4, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    imported := some true
    importContractBy := some .main
    importPriceBy := some .main
    importSoldBy := some .main
    numberOffice := some .second }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2013Du11796
