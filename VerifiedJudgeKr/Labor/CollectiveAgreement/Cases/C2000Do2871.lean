import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2001-06-26 선고 2000도2871 (업무방해)

원문: precedent-kr `형사/대법원/대법원_2001-06-26_2000도2871.md` (sha256 `ac6aee51fff23f85…`).
문장 대장: `docs/cba32/ledger/2000도2871.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2000Do2871

namespace I1

/-!
## 쟁점 2000도2871-1 — 보정용

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s8] 원문: "이 사건 쟁의행위는 노동위원회의 조정절차를 거친 뒤에 이루어진 것으로서 그 절차에 있어 정당성이 인정된다는 원심의 판단 역시 정당하며"

**미증명** (no_facts): MediationDone w에는 쟁의행위를 시작한 날(strikeOn)이 필요한데 판결문에 쟁의행위·조정신청의 날짜나 조정이 어떻게 끝났는지를 말하는 구절이 없다. s8의 '노동위원회의 조정절차를 거친 뒤에 이루어진 것'은 조정결정이 없어도 조정절차를 거친 것인지라는 바로 그 다툰 점의 결론이어서 mediationClosed 사실로 옮기지 않았다.
-/

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2000Do2871
