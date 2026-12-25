import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-03-14 선고 2006도6049 (교원의노동조합설립및운영등에관한법률위반·업무방해·명예훼손·집회및시위에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2008-03-14_2006도6049.md` (sha256 `3230c9ae19e8a74c…`).
문장 대장: `docs/defamation/ledger/2006도6049.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2006Do6049

namespace I1

/-!
## 쟁점 2006도6049-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s57] 원문: "형법 제310조에서 정한 공공의 이익에 관한 법리를 오해하는 등으로 판결 결과에 영향을 미친 것임이 분명하므로, 이 점을 지적하는 검사의 상고이유의 주장은 이유 있다."

**미증명** (no_facts): 제310조의 공익성 판단만 뒤집었다. 사실 적시·특정·저하 내용·고의를 말하는 이 법원의 구절이 없고, 원심의 진실 인정은 파기된 판단의 일부다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s55] 원문: "아파트 앞에서 피해자들의 주소까지 명시하여" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s55] 원문: "오로지 공공의 이익에 관한 것이라고 보기는 어렵다" -/
  a1 : ¬ w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    publicInterest := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2006Do6049
