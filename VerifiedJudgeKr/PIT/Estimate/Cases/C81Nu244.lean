import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1983-02-08 선고 81누244 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-02-08_81누244.md` (sha256 `5d51387c83d18ac9…`).
문장 대장: `docs/pit80/ledger/81누244.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C81Nu244

namespace I1

/-!
## 쟁점 81누244-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s17] 원문: "합리성과 타당성을 결여한 추계과세처분으로서 위법하다 할 것이다"

**미증명** (rule_gap): [규칙 추가 검토에서 내림] 높은 율을 장부 미비(계속 추계)만을 이유로 적용한 것이 위법하다는 결론은 '그밖에 이를 인정할 만한 자료가 없으므로'라는 증명 부족의 평가에 달려 있다. 이를 전제로 받으면 합리성이 없다는 결론을 되풀이한다. 같은 판시를 한 81누286, 83누163, 83누368도 각 사건의 증거에 대한 판단이고, 장부 미비만으로는 안 된다는 일반 법리 문장이 아니다.
-/

end I1

end VJK.PIT.Estimate.Cases.C81Nu244
