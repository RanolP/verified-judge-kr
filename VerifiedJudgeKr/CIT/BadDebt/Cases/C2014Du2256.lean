import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2017-12-22 선고 2014두2256 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-22_2014두2256.md` (sha256 `a85c0e9ebb666e93…`).
문장 대장: `docs/cit34/ledger/2014두2256.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2014Du2256

namespace I1

/-!
## 쟁점 2014두2256-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s30] 원문: "이 사건 전환사채의 매도에 따른 처분손실은 손금에 산입할 수 있다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: relation_time
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "2008. 3. 14. 이 사건 전환사채를 디아이 등에게" -/
  f2 : w.eventDate = some 20080314

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "2005. 5. 10. 에어미디어의 발행주식 49.99%를 매도함으로써 원고가 이 사건 전환사채를 매도할 당시에는 원고와 에어미디어의 특수관계가 이미 소멸하였으므로" -/
  a1 : w.relationEnded = some 20050510

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.relationTimeException → ¬ AdvanceExcluded w := by
  intro hs h
  exact h.1.2.elim hs (fun hn => hn ⟨20050510, 20080314, ha.a1, hf.f2, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    relationEnded := some 20050510
    eventDate := some 20080314 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.BadDebt.Cases.C2014Du2256
