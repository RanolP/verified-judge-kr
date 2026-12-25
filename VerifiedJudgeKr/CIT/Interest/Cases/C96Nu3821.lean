import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1997-07-08 선고 96누3821 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-07-08_96누3821.md` (sha256 `b09cf2bfd6530fbb…`).
문장 대장: `docs/cit28/ledger/96누3821.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C96Nu3821

namespace I1

/-!
## 쟁점 96누3821-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s80] 원문: "법인세법 제18조의3이 정하는 부동산에 해당한다고 본 것은 옳고"

**미증명** (no_facts): 원고가 다툰 사용제한 예외(구 규칙 제18조 제4항 제1호, 취득 전 도로 지적고시)를 배척할 사실이 없다. 취득일·지적고시일이 판결문에 없고, 취득 전 지적고시는 '원고의 주장 자체에 의하더라도'라고 원고 주장을 전제로 한 가정 판단(s82)뿐이다. 예외를 뺀 본문 요건만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s59] 원문: "차고지를 1984. 3. 15. 다른 곳으로 이전한 후" -/
  f1 : w.ground = .unused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s59] 원문: "이 사건 토지들을 그 업무에 사용하지 아니하고 나대지 상태로 보유" -/
  a1 : ¬ w.directlyUsed
  /-- [s60] 원문: "유예기간(1990. 4. 4.의 개정 전에는 취득 후 2년, 위 개정 이후에는 취득 후 1년)이 도과한 것도 역수상 명백" -/
  a2 : w.gracePassed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.directlyUsed ∧ GraceOver w := by
  exact ⟨ha.a1, Or.inl ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .unused
    directlyUsed := False
    gracePassed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C96Nu3821
