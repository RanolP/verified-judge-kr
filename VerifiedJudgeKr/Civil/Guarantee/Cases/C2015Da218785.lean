import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2016-11-09 선고 2015다218785 (손해배상(건))

원문: precedent-kr `민사/대법원/대법원_2016-11-09_2015다218785.md` (sha256 `384323df73c4ebb1…`).
문장 대장: `docs/guar428/ledger/2015다218785.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2015Da218785

namespace I1

/-!
## 쟁점 2015다218785-1 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s20] 원문: "실권된 채권의 권리자의 보증인이나 물상보증인에 대한 권리에는 영향을 미치지 않는 것으로 보아야 할 것이므로"

**미증명** (rule_gap): 주채무는 회생계획의 내용이 아니라 신고하지 않은 채 계획이 인가되어 채무자회생법 제251조에 따라 실권되었다. 다툰 점이 그 실권에도 제250조 제2항이 적용되는지인데 규칙에는 실권에 관한 법리가 없다. 실권을 계획에 따른 감면(w.cut = .plan)으로 옮기면 다툰 결론을 전제로 넣는 것(순환)이어서 옮기지 않았다. 채권자가 신용보증기금 등이 아니라는 점도 당사자 표시에만 있다.
-/

end I1

end VJK.Civil.Guarantee.Cases.C2015Da218785
