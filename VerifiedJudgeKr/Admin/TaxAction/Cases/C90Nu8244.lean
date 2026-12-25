import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 1991-07-26 선고 90누8244 (부가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-07-26_90누8244.md` (sha256 `444ca7a5881e9538…`).
문장 대장: `docs/adm19/ledger/90누8244.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C90Nu8244

namespace I1

/-!
## 쟁점 90누8244-1 — hold-out(사후 검증)

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s20] 원문: "이와 같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 판결문에 이 사건의 신고·증액경정·취소의 경위를 말하는 인정사실 문장이 없다. s19는 일반 법리, s20은 "같은 취지의 원심판단"의 수긍뿐이다. 빠진 사실: 신고로 확정된 금액, 증액경정처분, 그 취소. 증액경정 취소 뒤에도 신고액만큼의 부과처분이 남는다는 법리(s19)도 규칙에 없다(ledger_gaps.txt).
-/

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C90Nu8244
