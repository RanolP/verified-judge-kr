import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2014-11-27 선고 2012두18356 (원천징수법인세환급거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-11-27_2012두18356.md` (sha256 `16716ef6f8ef2fd9…`).
원심: 서울고등법원 2012-07-11 선고 2012누8382, precedent-kr `세무/하급심/서울고등법원_2012-07-11_2012누8382.md` (sha256 `41735b826e614973…`).
문장 대장: `docs/cit93/ledger/2012두18356.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2012Du18356

namespace I1

/-!
## 쟁점 2012두18356-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s18] 원문: "원고의 경정청구를 거부한 이 사건 처분이 위법하다고 본 것은 결과적으로 정당"

**미증명** (other): 이 판결의 법리(미국법인의 국내 미등록 특허권 대가는 한·미 조세조약상 국내원천소득이 될 수 없다)는 대법원 2025. 9. 18. 선고 2021두59908 전원합의체 판결이 2012두18356 판결을 들어 변경했다. 변경된 법리로는 특허기술이 국내 제조·판매에 사실상 쓰인 대가인지에 따라 결론이 달라지는데 대법원은 그 점을 살피지 않았다(s20). 원심은 국내에서 사용한 대가가 포함되어 있지 않다고 보았으나(a40) 상고이유로 다투어졌고 대법원이 판단하지 않았으므로 전제로 쓰지 않는다. 폐기된 법리로 결론을 끌어내지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "국내에는 등록되지 아니하고 국외에서만 등록된 특허권의 사용대가" -/
  f2 : w.patentUnregisteredInKR = true
  /-- [원심 서울고등법원 2012-07-11 선고 2012누8382 · a30] 원문: "대한민국과 미합중국 간 국내원천소득 구분에 관하여는 한미조세협약이 법인세법에 우선하여 적용된다"
  상급심이 수긍함: [s14] "조세조약이 우선하여 적용된다" -/
  f3 : w.claimed = some .us
  /-- [s12] 원문: "국외에서만 등록된 특허권의 사용대가인" -/
  f4 : w.asserted = .royalty
  /-- [s12] 원문: "국내에는 등록되지 아니하고 국외에서만 등록된 특허권의 사용대가" -/
  f5 : w.object = .patent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    patentUnregisteredInKR := true
    claimed := some .us
    asserted := .royalty
    object := .patent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2012Du18356
