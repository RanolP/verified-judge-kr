import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2016-10-13 선고 2016두39849 (부가가치세환급경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-10-13_2016두39849.md` (sha256 `5d417b5940a8b4cd…`).
문장 대장: `docs/vat17/ledger/2016두39849.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2016Du39849

namespace I2

/-!
## 쟁점 2016두39849-2 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제하지 않는다
[s20] 원문: "그 매입세액은 매출세액에서 공제될 수 없다"

이 판결이 스스로 세운 법리로 증명함: import_vat_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "명의로 중국산 남성용 의류를 수입한 거래" -/
  f1 : w.imported = some true
  /-- [s17] 원문: "일구상사 등의 명의로 납부된 부가가치세를" -/
  f2 : w.importVatPaidIn = some .other
  /-- [s17] 원문: "2011년 2기분부터 2013년 1기분까지" -/
  f3 : w.lastImportPeriod = some 20131
  /-- [s17] 원문: "2013. 11. 7.(원심판결의 ‘2014. 11. 7.’은 오기로 보인다) 일구상사 등의 명의로 납부된 부가가치세를 원고의 기납부세액으로 공제하면서" -/
  f4 : w.ownCreditPeriod = some 20132
  /-- [s18] 원문: "관세조사결과 명의대여 사실이 확인됨에 따라 당초 잘못 발급된 일구상사 등 명의의 수입세금계산서를 취소하고" -/
  f5 : w.byMistake = some false

theorem holding (w : World) (hf : Findings w) : ImportVatMismatch w := by
  exact ⟨hf.f1, by simp [MistakeExcused, hf.f5], hf.f2, 20131, 20132, hf.f3, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    imported := some true
    importVatPaidIn := some .other
    lastImportPeriod := some 20131
    ownCreditPeriod := some 20132
    byMistake := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.InputTax.Cases.C2016Du39849
