import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2003-06-24 선고 2003다18005 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2003-06-24_2003다18005.md` (sha256 `7c218dff46a253e7…`).
문장 대장: `docs/prov288/ledger/2003다18005.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2003Da18005

namespace I1

/-!
## 쟁점 2003다18005-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s12] 원문: "이 사건 확정 판결이 존재하는 것만으로 이 사건 가압류를 취소할 사정의 변경이 있었다고 보아서는 아니 될 것"

**미증명** (vocab_gap): 순환: 본안 패소가 장래 청구권의 발생이 아직 확정되지 않았다는 이유뿐인지(notYetAccrued)가 원심과 대법원의 결론을 가른 점이라 s10의 판단을 전제로 받지 않았다. 매매계약이 유효하게 존속해 이행이 아직 불가능하지 않다는 기각 이유(s6)를 옮길 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "피신청인 패소 판결의 확정은 이 사건 가압류를 취소할 사정의 변경에 해당한다고 판단" -/
  f1 : w.ground = some .changed
  /-- [s6] 원문: "청구 기각의 판결(위 법원 2001가합13307호, 이하 '이 사건 확정 판결'이라 한다)을 선고하여, 위 판결이 2002. 2. 25. 그대로 확정된 사실" -/
  f2 : w.circumstance = some .lostFinal
  /-- [s6] 원문: "채권(1996. 10. 23. 자 양도 약정이 유효함을 전제로 하는 양도대금채권 및 민사 조정의 성립을 전제로 하는 합의금 기타 일체의 금전채권)의 가압류를 신청하였고, 위 법원은 그 다음날 이를 인용하는 결정" -/
  f3 : w.measure = some .attachment
  /-- [s6] 원문: "채권(1996. 10. 23. 자 양도 약정이 유효함을 전제로 하는 양도대금채권 및 민사 조정의 성립을 전제로 하는 합의금 기타 일체의 금전채권)의 가압류를 신청하였고, 위 법원은 그 다음날 이를 인용하는 결정" -/
  f4 : w.form = some .decision

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .lostFinal
    measure := some .attachment
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2003Da18005
