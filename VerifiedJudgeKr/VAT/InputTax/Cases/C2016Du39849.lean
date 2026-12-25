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

**미증명** (rule_gap): 다툼은 명의대여가 드러나 실제 수입자에게 다시 발급한 수입세금계산서의 "납부 연월일"이 사실과 다른지다. 누구의 납부를 납부로 보는지와 납부 연월일의 과세기간 불일치 사유가 규칙에 없다. 발급일(2013. 11. 7.)만으로 과세기간 경과 발급을 적용하면 이 다툼을 건너뛴다.
-/

end I2

end VJK.VAT.InputTax.Cases.C2016Du39849
