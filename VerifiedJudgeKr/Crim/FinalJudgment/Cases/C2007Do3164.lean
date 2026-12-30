import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2007-06-29 선고 2007도3164 (특수강도·특수절도·특정범죄가중처벌등에관한법률위반(절도)·자동차관리법위반·위증)

원문: precedent-kr `형사/대법원/대법원_2007-06-29_2007도3164.md` (sha256 `657140b570176674…`).
문장 대장: `docs/jeop326/ledger/2007도3164.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2007Do3164

namespace I1

/-!
## 쟁점 2007도3164-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유가 없다
[s10] 원문: "피고인에 대한 수사와 공소제기가 위법하다거나 함정수사에 해당한다고 할 수 없고"

**미증명** (no_facts): 순환: 함정수사에 해당하지 않는다는 말은 다툰 점의 결론이라 ¬ w.inducedIntent로 받지 않았다. 유인자가 없었다거나 수사기관이 아니었다는 인정도 적혀 있지 않다. 체포를 늦추고 추가 범행을 지켜보았다는 사정은 "사정만으로는"이라는 가정으로만 나오고 옮길 어휘도 없다.
-/

end I1

end VJK.Crim.FinalJudgment.Cases.C2007Do3164
