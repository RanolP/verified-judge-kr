import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1981-08-25 선고 81노1302 (특정범죄가중처벌등에관한법률위반피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1981-08-25_81노1302.md` (sha256 `07394bfc98fbff94…`).
문장 대장: `docs/agg3/ledger/81노1302.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C81No1302

namespace I1

/-!
## 쟁점 81노1302-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s178] 원문: "특정범죄가중처벌등에 관한 법률(이하 “특가법”으로 줄여쓴다) 제8조 제1항 제1호"

**미증명** (no_facts): 각 세목의 신고기한은 별지 (6)에만 있고 본문에 날짜가 없어 기수 연도를 정할 수 없다. 또 순환: 전매소득에서 5,000만 원과 필요비를 빼는지, 점포 3개를 넣는지를 다투어 고쳐 계산한 것이 이 세액이므로 결론 액수를 사실로 받지 않았다. 규칙과의 충돌: 법원은 1978년 1기·2기 부가가치세와 1978년도분 소득세를 귀속연도로 묶어 하나의 죄로 보았으나 규칙은 기수가 된 역년으로 나눈다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s178] 원문: "특정범죄가중처벌등에 관한 법률(이하 “특가법”으로 줄여쓴다) 제8조 제1항 제1호" -/
  f1 : w.law = .tax
  /-- [s179] 원문: "조세범처벌법 제9조 제1항" -/
  f2 : w.base = some .taxEvasion
  /-- [s178] 원문: "1980. 12. 18. 개정전의 특정범죄가중처벌등에 관한 법률" -/
  f3 : w.citedOldBefore = some 19801218
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lowerOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s122] 원문: "국세합계 금 251,906,376원을 포탈하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    baseCrime := True
    citedOldBefore := some 19801218 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 81노1302-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s226] 원문: "특가법 제8조 제1항에도 해당되지 않는 것이 명백하다"

**미증명** (rule_gap): 법원은 방위세 포탈이 조세범처벌법 제9조 제1항의 죄가 아니어서 제8조에도 들지 않는다고 했다. 규칙의 Excluded에는 본죄가 가중처벌 대상 범죄가 아니라는 갈래가 없고, Base에도 방위세 포탈을 가려 적을 말이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s226] 원문: "특가법 제8조 제1항" -/
  f1 : w.law = .tax
  /-- [s218] 원문: "방위세 금 33,748,218원(168,741,090원×20/100)을 포탈한 사실은 인정되나" -/
  f2 : w.acts = [⟨.cash 33748218, .self, none, none, none⟩]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.lowerOn = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    acts := [⟨.cash 33748218, .self, none, none, none⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C81No1302
