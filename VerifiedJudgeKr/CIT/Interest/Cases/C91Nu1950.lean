import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1992-02-25 선고 91누1950 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-02-25_91누1950.md` (sha256 `ced3bbb9228a36da…`).
문장 대장: `docs/cit28/ledger/91누1950.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C91Nu1950

namespace I1

/-!
## 쟁점 91누1950-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s9] 원문: "같은 취지에서 나온 원심판단은 정당하고"

**미증명** (rule_gap): "임대에 쓰이고 있는 건축물이 없는 토지"(구 규칙 제18조 제3항 제11호)의 요건 규칙이 없다(ground의 otherListed는 요건 규칙이 없어 ¬RealtyBody가 공허하게 성립하므로 쓰지 않는다). 원심(90구11204)을 읽었다: 원고가 부동산임대업 법인이고 대지를 임대했으며 임차인이 승낙을 받아 건물을 신축했다는 다툼 없는 사실(a7~a10)이 있다. World에는 건축물 유무를 담을 필드도 없다.
-/

end I1

end VJK.CIT.Interest.Cases.C91Nu1950
