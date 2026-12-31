import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-05-11 선고 2004두7993 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-05-11_2004두7993.md` (sha256 `e33d693f18f38930…`).
원심: 서울고등법원 2004-06-25 선고 2003누12389, precedent-kr `세무/하급심/서울고등법원_2004-06-25_2003누12389.md` (sha256 `613c3b9454e3f9aa…`).
문장 대장: `docs/cit52/ledger/2004두7993.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2004Du7993

namespace I1

/-!
## 쟁점 2004두7993-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s11] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "3급에 해당하는 지점장, 차장, 과장, 소장(이하 ‘지점장 등’이라 한다)에게는 주택규모나 종류에 상관없이 일정액의 사택보조금을 지급(무상대여)하는 점" -/
  f1 : w.form = .lending
  /-- [s10] 원문: "사택보조금을 무상으로 대여하는 것" -/
  f2 : w.price = 0
  /-- [s10] 원문: "그보다 하위직급에 있어 사택을 제공받지 못하고 사택보조금을 지급받은 지점장 등" -/
  f3 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer
  /-- [원심 서울고등법원 2004-06-25 선고 2003누12389 · a12] 원문: "그 직원 가운데 자택에서 출퇴근이 불가능한 원거리로 전출된 지점장, 차장, 과장, 소장들(이하 ‘이 사건 지점장 등’이라고 한다)에게"
  상급심이 수긍함: [s11] "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고" -/
  f4 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer
  /-- [원심 서울고등법원 2004-06-25 선고 2003누12389 · a12] 원문: "사택보조금(이하 ‘이 사건 사택보조금’이라고 한다) 명목으로 무상 대여하였다"
  상급심이 수긍함: [s11] "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고" -/
  f5 : w.form = .lending ∧ w.price = 0

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 사택보조금의 지급이 건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결한 비정상적인 거래라고 할 수는 없다" -/
  a1 : w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  have _ := hf
  exact not_denied_of_rational w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .lending
    tiesFromTaxpayer := [.officerOrEmployee]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2004Du7993
