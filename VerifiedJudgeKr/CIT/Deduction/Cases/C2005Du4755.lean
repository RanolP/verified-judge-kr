import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2007-11-15 선고 2005두4755 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-11-15_2005두4755.md` (sha256 `9469e9285000dff2…`).
문장 대장: `docs/cit19/ledger/2005두4755.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2005Du4755

namespace I2

/-!
## 쟁점 2005두4755-2 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s11] 원문: "더 이상 사업에 공하여지지 않는 자산으로서 감가상각의 대상이 될 수 없다고 판단하였는바"

**미증명** (no_facts): 임차인이 렌탈자산을 반환하지 않았다는 것은 원심이 '반환하지 않았다면'이라는 가정으로만 적었고, 감가상각 대상에서 빼는 규칙도 없다.
-/

end I2

end VJK.CIT.Deduction.Cases.C2005Du4755
