import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2020-12-10 선고 2019도12282 (군인등강제추행ㆍ협박ㆍ명예훼손)

원문: precedent-kr `형사/대법원/대법원_2020-12-10_2019도12282.md` (sha256 `adf9a572be913cfe…`).
문장 대장: `docs/defamation/ledger/2019도12282.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2019Do12282

namespace I1

/-!
## 쟁점 2019도12282-1 — 검증용(사후 검증)

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s42] 원문: "그런데도 원심은 그 판시와 같은 사정만을 들어 이 부분 공소사실을 무죄로 판단하였으니 원심의 판단에는 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 명예훼손에 관한 법리를 오해한 잘못이 있다."

**미증명** (no_facts): 발언의 의미와 대상 피해자(s37), 비난 의도로 보인다는 판단(s39), 공개된 식당에 손님이 있었다는 사정(s41)은 있다. 다만 '설령 발언하였더라도'를 전제한 판단(s35)이 섞인 파기환송이고, 고의·위법성 조각 배척의 명시 판단이 없으며 공연성은 '인정할 수 있다'는 요건 결론이다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "피해자의 사회적 가치 내지 평가를 저하시키는 내용이다" -/
  a1 : w.defames

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defames := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2019Do12282
