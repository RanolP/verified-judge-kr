import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2022-02-24 선고 2019두47100 (법인세원천징수처분등취소)

원문: precedent-kr `세무/대법원/대법원_2022-02-24_2019두47100.md` (sha256 `c91a1569677c8c55…`).
문장 대장: `docs/pit127/ledger/2019두47100.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2019Du47100

namespace I1

/-!
## 쟁점 2019두47100-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s26] 원문: "특허권의 속지주의 원칙 및 국내법에 의한 조약배제에 관한 법리를 오해하는 등의 잘못이 없다"

**미증명** (other): 이 판결의 법리(미국법인의 국내 미등록 특허권 대가는 한·미 조세조약상 국내원천소득이 될 수 없다)는 대법원 2025. 9. 18. 선고 2021두59908 전원합의체 판결이 2019두47100 판결을 들어 변경했다. 변경된 법리로는 특허기술이 국내 제조·판매에 사실상 쓰인 대가인지에 따라 결론이 달라지는데 그 인정사실이 없다. 폐기된 법리로 결론을 끌어내지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "미합중국(이하 ‘미국’이라 한다)의 법률에 따라 설립된 미국법인" -/
  f1 : w.payeeUsLaw = true
  /-- [s25] 원문: "이 사건 사용료 중 국내 미등록 특허권에 대한 사용료" -/
  f2 : w.patentUnregisteredInKorea = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payeeUsLaw := true
    patentUnregisteredInKorea := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Withholding.Cases.C2019Du47100
