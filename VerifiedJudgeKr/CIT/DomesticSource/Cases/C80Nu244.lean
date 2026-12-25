import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1981-10-13 선고 80누244 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1981-10-13_80누244.md` (sha256 `b7f2d10ab1db010e…`).
문장 대장: `docs/cit93/ledger/80누244.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C80Nu244

namespace I1

/-!
## 쟁점 80누244-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s15] 원문: "원심의 위와 같은 인정판단은 적법히 수긍되고"

**미증명** (no_facts): 콘테이너(용구) 사용료 조항이 삭제(법률 제7005호) 전인 판임을 말하는 문장이나 지급일이 인정사실·원심 소개·판단 문장에 없다(`lawBefore`·`payDate`). 종전 lawBefore := 5581은 "법인세법 제55조"라는 조문 번호에서 미루어 정한 것이었다. 그 번호는 참조조문뿐 아니라 본문의 원심 인정·판단 소개(s11, s14)에도 있다. 조문 번호를 적용 법령 판의 근거로 볼지는 사람이 정한다. 원심 서울고법 79구501은 PRECEDENT_KR에서 확인 못 함. 나머지 전제(임차·사용, 국내 사용, 용구 판단)는 그대로다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "콘테이나를 임차 사용한 대가로 동 회사에 지급한 임차사용료" -/
  f2 : w.asserted = .royalty
  /-- [s13] 원문: "콘테이나를 임차 사용한 대가" -/
  f3 : w.object = .equipment
  /-- [s13] 원문: "콘테이나를 임차 사용한" -/
  f4 : w.leasedAndUsed = true
  /-- [s13] 원문: "국내에서의 외국화물 또는 보세화물의 적재수송에 사용" -/
  f5 : w.usedInKR = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "수송용구로서" -/
  a1 : w.isImplement

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty
    object := .equipment
    leasedAndUsed := true
    usedInKR := true
    isImplement := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C80Nu244
