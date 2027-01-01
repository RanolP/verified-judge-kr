import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2010-09-30 선고 2010도6490 (특정경제범죄가중처벌등에관한법률위반(배임)·특정경제범죄가중처벌등에관한법률위반(사기)·상호저축은행법위반·업무상배임·사기·사기미수·위계공무집행방해·사문서위조·위조사문서행사·특정경제범죄가중처벌등에관한법률위반(알선수재)·무고·주식회사의외부감사에관한법률위반·부정수표단속법위반·조세범처벌법위반·공정증서원본불실기재·불실기재공정증서원본행사)

원문: precedent-kr `형사/대법원/대법원_2010-09-30_2010도6490.md` (sha256 `3df2ce6cc41c544d…`).
문장 대장: `docs/badcheck2/ledger/2010도6490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2010Do6490

namespace I1

/-!
## 쟁점 2010도6490-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s32] 원문: "이 부분 공소사실을 유죄로 인정한 제1심판결을 그대로 유지한 원심 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 제시기간 안의 제시, 지급거절 사유, 지급되지 않으리라는 예견을 말하는 구절이 없다. 속아서 발행한 사정은 대내적 사유라는 판단만 있고, 예견은 다툰 책임의 핵심이라 유죄 결론에서 거꾸로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제2조 제1항, 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s32] 원문: "이 사건 수표 발행에 있어" -/
  f2 : w.act = some .delivered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "공범관계에 있는 피고인과 피고인 2" -/
  a1 : w.conspired

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.unawareOfIssue ≠ some true → Drawer w ∧ Issued w := by
  exact fun h => ⟨Or.inr ⟨ha.a1, h⟩, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .delivered
    conspired := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2010Do6490
