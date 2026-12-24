import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2002-08-23 선고 2000도329 (출판물에의한명예훼손·공문서변조·변조공문서행사)

원문: precedent-kr `형사/대법원/대법원_2002-08-23_2000도329.md` (sha256 `1f0e1ecbb6e293f0…`).
문장 대장: `docs/defamation/ledger/2000도329.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2000Do329

namespace I1

/-!
## 쟁점 2000도329-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s27] 원문: "그 적시사실이 허위라고 볼 수 있음은 물론 피고인에게 그 허위성에 대한 인식이나 피해자를 비방할 목적이 있었다고 볼 것임에도 불구하고, 피고인의 변소와 이 사건 감사 후에 나타난 정황들에 치우친 나머지 공소사실에 부합하는 증거들의 신빙성을 탄핵하기에 충분치 못한 증거나 정황들을 가지고 위 증거들을 배척하고 피고인에 대하여 무죄를 선고한 제1심판결을 유지한 원심판결에는 채증법칙을 위반하여 사실을 오인하였거나 출판물에 의한 명예훼손죄의 범의 등에 관한 법리를 오해한 위법이 있고, 이러한 위법은 판결 결과에 영향을 미쳤다"

**미증명** (no_facts): 제309조 목표에 필요한 매체(신문·잡지·라디오·기타 출판물)를 적은 인정 구절이 없다. s26은 '기자회견'에서 '공표'했다고만 한다. 제307조 목표에는 공연성 사실·특정·고의·사회상규 판단이, 제309조에는 특정·고의·공공의 이익(또는 특별한 악의)·사회상규 판단이 따로 필요한데 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (5개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "피고인이 공표한 사실은 진실에 터잡지 아니한 허위의 사실" -/
  a1 : w.falsityProven
  /-- [s26] 원문: "진실에 터잡지 아니한 허위의 사실" -/
  a2 : ¬ w.mainPartTrue
  /-- [s26] 원문: "그 허위성에 관한 인식도 있었다" -/
  a3 : w.knewFalse
  /-- [s26] 원문: "사회적 평가가 현저히 저하될 만한 요소" -/
  a4 : w.defames
  /-- [s26] 원문: "비방할 목적도 있었다" -/
  a5 : w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := True
    mainPartTrue := False
    knewFalse := True
    defames := True
    slanderPurpose := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2000Do329
