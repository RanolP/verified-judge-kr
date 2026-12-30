import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 서울지법 북부지원 1995-10-16 선고 95카단8516 (가압류결정취소)

원문: precedent-kr `민사/하급심/서울지법 북부지원_1995-10-16_95카단8516.md` (sha256 `410e5a3da60d1a9f…`).
문장 대장: `docs/prov288/ledger/95카단8516.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C95KaDan8516

namespace I1

/-!
## 쟁점 95카단8516-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 없다
[s10] 원문: "위 부동산가압류결정의 취소를 구하는 이 사건 신청은 이유 없으므로"

**미증명** (rule_gap): 이미 집행증서(약속어음 공정증서)가 있으면 제소명령에 따라 다시 소를 제기할 필요가 없다는 이유로 기각했다. 규칙의 제소명령 불이행(OrderDefault)은 집행권원이 있는 경우를 예외로 두지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "제소기간 내에 그 본안의 소를 제기하지 않았다는 것을 원인으로 위 부동산가압류결정의 취소를 구하는 이 사건 신청" -/
  f1 : w.ground = some .order
  /-- [s8] 원문: "그 명령정본이 1995. 7. 18. 피신청인에게 송달된 사실" -/
  f2 : w.orderServed = some 19950718
  /-- [s8] 원문: "7일 이내에 본안의 소를 제기하라는 제소명령결정을 하였고" -/
  f3 : w.orderDays = some 7
  /-- [s8] 원문: "당원이 1994. 10. 12. 신청인 소유의 위 부동산에 대하여 신청취지 기재와 같은 가압류결정을 한 사실" -/
  f4 : w.form = some .decision
  /-- [m1] 원문: "민사소송법 제705조" -/
  f5 : w.citedAct = some .procedure

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    orderServed := some 19950718
    orderDays := some 7
    form := some .decision
    citedAct := some .procedure }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C95KaDan8516
