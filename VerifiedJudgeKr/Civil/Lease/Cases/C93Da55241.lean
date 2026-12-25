import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1994-02-22 선고 93다55241 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_1994-02-22_93다55241.md` (sha256 `4635d05c015d91c2…`).
문장 대장: `docs/lease3/ledger/93다55241.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C93Da55241

namespace I1

/-!
## 쟁점 93다55241-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s13] 원문: "원심이 피고의 원고에 대한 나머지 보증금 8,000,000원의 부당이득반환의무와 원고의 이 사건 건물부분 명도의무 사이에는 동시이행관계에 있다고 한 것은 정당하고"

**미증명** (no_facts): 판결문은 원심이 '그 판시사실을 인정한 다음'이라고만 하고 임대차계약, 인도·주민등록·확정일자, 상대방의 권리와 그 날짜 등 PriRequisites w의 요건사실을 하나도 적지 않았다. 8,000,000원은 '나머지 임차보증금'이어서 보증금 액수로 옮길 수 없다. 대법원이 실제로 판단한 것(배당받지 못한 우선채권자의 부당이득반환청구, 보증금 반환과 명도의 동시이행)은 규칙 밖이다.
-/

end I1

end VJK.Civil.Lease.Cases.C93Da55241
