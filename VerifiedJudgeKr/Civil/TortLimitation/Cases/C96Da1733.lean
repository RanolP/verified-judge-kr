import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1997-02-11 선고 96다1733 (손해배상(공))

원문: precedent-kr `민사/대법원/대법원_1997-02-11_96다1733.md` (sha256 `67a616c654c1ed2f…`).
문장 대장: `docs/tort766/ledger/96다1733.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C96Da1733

namespace I2

/-!
## 쟁점 96다1733-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s21] 원문: "이를 배척한 것은 정당하고"

**미증명** (rule_gap): 법원은 공동광업권자가 손해배상청구권을 준합유하므로 기존 공동광업권자(원고들)의 소 제기로 청구권 전부의 시효가 중단되고, 그 뒤 지분을 양수한 공동소송참가인들의 지분 부분만 따로 시효가 진행하지 않는다고 했다(s20, s21). 규칙의 Interrupted는 승인과 최고에 따른 중단만 담고 있고, 다른 준합유자의 재판상 청구에 따른 중단(민법 제168조 제1호, 제169조)은 없다(rules_notes.md의 '규칙이 다루지 않는 것'). 또 판결문에는 사고일, 원고들의 소 제기일, 공동소송참가일이 없어 '시효가 완성되기 이전에 … 제기되었다'(s21)는 구절을 날짜로 옮길 수 없다.
-/

end I2

end VJK.Civil.TortLimitation.Cases.C96Da1733
