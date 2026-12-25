import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1986-09-23 선고 86누109 (연대납세의무자지정처분무효확인)

원문: precedent-kr `세무/대법원/대법원_1986-09-23_86누109.md` (sha256 `83f83746fd6c13f6…`).
문장 대장: `docs/ntc9/ledger/86누109.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C86Nu109

namespace I1

/-!
## 쟁점 86누109-1 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s15] 원문: "이 사건 과세처분이 증여자인 원고에게 적법하게 고지된 바 없어 그 효력이 발생할 수 없다"

**미증명** (rule_gap): 증여자의 연대납세의무를 상속세법 시행령 제39조의 납부통지로 확정할 수 있는지, 국세징수법 제9조의 납세고지가 따로 있어야 하는지가 쟁점인데 규칙에 없다. "납세고지가 없었다"를 전제로 받아 고지 없음을 증명하는 것은 같은 말이다.
-/

end I1

end VJK.NTS.Notice.Cases.C86Nu109
