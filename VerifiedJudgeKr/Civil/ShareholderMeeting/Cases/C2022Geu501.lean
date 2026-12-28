import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2022-04-19 선고 2022그501 (주주총회소집허가)

원문: precedent-kr `민사/대법원/대법원_2022-04-19_2022그501.md` (sha256 `cd5048135d71b230…`).
문장 대장: `docs/shmeet376/ledger/2022그501.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2022Geu501

namespace I1

/-!
## 쟁점 2022그501-1 — 검증용(사후 검증)

법원의 결론: 소수주주의 총회 소집을 허가할 수 없다
[s10] 원문: "회의목적사항으로 기재한 내용은 상법 및 특별항고인의 정관에서 정한 주주총회 결의사항에 포함되어 있지 않으므로"

**미증명** (vocab_gap): 순환: 목적사항이 총회의 권한에 속하는지(agendaInPower)가 바로 이 사건의 쟁점이고, 이를 말하는 구절은 법원이 법리를 적용한 결론(s10)뿐이다. 소명된 원자 사실은 목적사항이 '대표이사 해임 및 후임 대표이사 선임'이라는 것과 정관의 총회 결의사항에 그것이 없다는 것(s9)인데, 이를 따로 적을 필드와 대표이사 선임은 원칙적으로 이사회 권한이라는 규칙(제389조)이 없다.
-/

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2022Geu501
