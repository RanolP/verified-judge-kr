import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 2013-02-15 선고 2012두11904 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-02-15_2012두11904.md` (sha256 `6bc75b1eea186b42…`).
문장 대장: `docs/lux13/ledger/2012두11904.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C2012Du11904

namespace I1

/-!
## 쟁점 2012두11904-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "이 사건 토지가 실제로 회원제골프장으로 사용되는지에 관하여 심리하지 아니한 채"

**미증명** (court_undetermined): 대법원은 재산세 분리과세대상인 회원제골프장용 토지는 실제로 회원제골프장으로 사용되어야 한다는 법리만 밝히고, 원심이 이 사건 토지가 실제로 회원제골프장으로 사용되는지를 심리하지 않았다는 이유로 파기환송했다. 실제 사용(usedAsMember)에 관한 인정사실이 없고 법원이 중과(분리과세) 여부의 결론을 내지 않았다. 과세기준일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것) 제112조 제2항 제2호" -/
  f1 : w.lawBefore = some 10221
  /-- [m1] 원문: "구 지방세법 시행령(2010. 9. 20. 대통령령 제22395호로 전부 개정되기 전의 것) 제131조의2 제3항 제10호" -/
  f2 : w.decreeBefore = some 22395
  /-- [s10] 원문: "구 지방세법이 규정한 재산세 분리과세대상" -/
  f3 : w.tax = .property
  /-- [s10] 원문: "이 사건 토지를 구분등록하였다는 사정" -/
  f4 : w.object = .land
  /-- [s10] 원문: "원고가 체육시설법에 따라 회원제골프장업의 등록을 하면서 이 사건 토지를 구분등록하였다는 사정" -/
  f5 : w.golfRegistered = true
  /-- [s10] 원문: "원고가 체육시설법에 따라 회원제골프장업의 등록을 하면서 이 사건 토지를 구분등록하였다는 사정" -/
  f6 : w.memberCourse = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10221
    decreeBefore := some 22395
    tax := .property
    object := .land
    golfRegistered := true
    memberCourse := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C2012Du11904
