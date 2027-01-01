import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1992-05-12 선고 91누6887 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-05-12_91누6887.md` (sha256 `9baa0a17bfa8f0b6…`).
문장 대장: `docs/cit93/ledger/91누6887.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C91Nu6887

namespace I1

/-!
## 쟁점 91누6887-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s13] 원문: "법리를 오해하여"

**미증명** (other): 이 판결의 법리(미국법인의 국내 미등록 특허권 대가는 한·미 조세조약상 국내원천소득이 될 수 없다)는 대법원 2025. 9. 18. 선고 2021두59908 전원합의체 판결이 91누6887 판결을 들어 변경했다. 변경된 법리로는 특허기술이 국내 제조·판매에 사실상 쓰인 대가인지에 따라 결론이 달라지는데 그 인정사실이 없다. s12의 "대한민국에서 사용한 데 따른 대가로 지급된 것이 아님"은 속지주의(s10, s11)에서 끌어낸 평가이고, 파기된 원심(s7)은 오히려 국내 생산 과정에서 사용했다고 보았다. 폐기된 법리로 결론을 끌어내지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "필립스석유주식회사 (이하 필립스라 약칭한다)는 폴리프로필렌이라는 물질에 대한 특허권" -/
  f1 : w.object = .patent
  /-- [s7] 원문: "대한민국과미합중국간의소득에관한조세의이중과세회피방지와탈세방지및국제무역과투자의증진을위한협약" -/
  f2 : w.claimed = some .us
  /-- [s7] 원문: "특허권의 사용료" -/
  f3 : w.asserted = .royalty
  /-- [s7] 원문: "위 특허권이 미국에 등록된 것이어서" -/
  f4 : w.patentUnregisteredInKR = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := .patent
    claimed := some .us
    asserted := .royalty
    patentUnregisteredInKR := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C91Nu6887
