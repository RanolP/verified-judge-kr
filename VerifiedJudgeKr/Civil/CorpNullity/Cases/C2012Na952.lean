import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 부산고등법원 2013-04-23 선고 2012나952 (주주총회결의부존재확인등)

원문: precedent-kr `민사/하급심/부산고등법원_2013-04-23_2012나952.md` (sha256 `38ad7e60f45f4800…`).
문장 대장: `docs/corpnull429/ledger/2012나952.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2012Na952

namespace I1

/-!
## 쟁점 2012나952-1 — hold-out(사후 검증)

법원의 결론: 회사에 대하여 주주권을 행사할 수 있다
[s45] 원문: "피고 회사에 대한 관계에서 주주의 권리를 행사할 수 있는 자는 여전히 원고라고 할 것이다"

**미증명** (no_facts): 순환: 이중으로 양수한 사람들 사이에서 원고의 명의개서가 적법한지, 곧 적법한 주주명부에 적힌 사람이 누구인지가 다툰 점이다(2009다88631-2와 같은 기준). 원고가 명부에 등재된 사실만으로 onRegister를 받으면 그 결론을 전제로 받는 것이 된다.
-/

end I1

namespace I2

/-!
## 쟁점 2012나952-2 — hold-out(사후 검증)

법원의 결론: 경합하는 양수인·압류채권자가 앞선다
[s45] 원문: "그 주식을 이중으로 양수한 피고 2, 4, 3 역시 확정일자 있는 증서에 의한 양도통지나 승낙이라는 요건을 갖추지 못한 이상"

**미증명** (no_facts): 순환: 뒤의 양수인(피고들)이 확정일자 있는 통지를 갖추지 못했다는 전제(perfected = some false)가 있어야 규칙(Loses)이 서는데, 그 점이 이 쟁점에서 바로 다툰 점이다. 피고들은 2010. 7. 2. 확정일자 있는 내용증명우편으로 통지했다고 주장했고(s30), 법원은 통지 권한을 위임받지 않았다는 이유로 그 통지의 효력을 부정했다(s43). 통지 권한과 현명을 다루는 어휘가 없어 그 앞 단계의 사실에서 끌어낼 수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s41] 원문: "피고 회사에 명의개서를 청구하여 주주명부에 원고가 피고 회사의 1인 주주로 등재된 사실은 앞서 본 바와 같고" -/
  f1 : w.rivalRegisteredFirst = some true
  /-- [s41] 원문: "소외 1의 원고에 대한 주식양도는 확정일자를 갖춘 통지나 승낙은 없었다고 할 것이다" -/
  f2 : w.rivalPerfected = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rivalRegisteredFirst := some true
    rivalPerfected := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2012Na952
