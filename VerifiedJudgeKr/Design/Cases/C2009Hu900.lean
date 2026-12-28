import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2009-05-28 선고 2009후900 (등록무효(디))

원문: precedent-kr `특허/대법원/대법원_2009-05-28_2009후900.md` (sha256 `bb27ce9aaee8e040…`).
문장 대장: `docs/design33/ledger/2009후900.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2009Hu900

namespace I1

/-!
## 쟁점 2009후900-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "No. 517의 옷걸이 제품이 이 사건 카탈로그에 의하여 이 사건 등록디자인의 출원 전에 공지되었는지 여부를 심리·판단하였어야 함에도"

**미증명** (court_undetermined): 대법원은 카탈로그의 발행시기와 제품의 제조시기를 더 심리하라며 파기환송했고, 출원 전 공지 여부를 스스로 정하지 않았다(s9). 공지되었다는 원심 인정(s7)은 파기되어 쓸 수 없다.
-/

end I1

end VJK.Design.Cases.C2009Hu900
