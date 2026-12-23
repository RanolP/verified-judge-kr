import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1998-06-09 선고 96누17998 (토지초과이득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-06-09_96누17998.md` (sha256 `f0517beb082b6b98…`).
문장 대장: `docs/nts55/ledger/96누17998.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C96Nu17998

namespace I1

/-!
## 쟁점 96누17998-1 — hold-out(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s8] 원문: "원고들은 이 사건 정기과세처분에 대하여는 별도의 전심절차를 거치지 아니하고 그 취소를 구할 수 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "정기과세기간(1990. 1. 1.부터 1992. 12. 31.까지)에 대한 토지초과이득세로" -/
  f1 : w.tax = .national
  /-- [s6] 원문: "피고가 이 사건 소송 계속중인 1995. 12. 5. 정기과세기간(1990. 1. 1.부터 1992. 12. 31.까지)에 대한 토지초과이득세로" -/
  f2 : w.dispDate = some 19951205
  /-- [s8] 원문: "위법 사유를 주장하며 적법한 전심절차를 거쳐 이 사건 소제기에 이르렀고" -/
  f3 : w.priorMerits = true
  /-- [s6] 원문: "1992. 11. 6. 위 각 예정과세처분의 취소를 구하는 이 사건 소송을 제기한 사실" -/
  f4 : w.suitFiled = some 19921106
  /-- [s6] 원문: "원고들은 1996. 1. 22. 종전의 청구에 갈음하여 위 각 정기과세처분의 취소를 구하는 것으로 청구를 변경하였으며" -/
  f5 : w.suitAmended = some 19960122

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "그 후 청구를 변경하여 이 사건 정기과세처분의 취소를 구하면서도 종전의 주장을 그대로 유지하고 있으므로" -/
  a1 : w.commonGround
  /-- [s7] 원문: "전심기관으로 하여금 기본적 사실관계와 법률문제에 대하여 다시 검토할 수 있는 기회를 부여하였다고 볼 수 있을 뿐만 아니라" -/
  a2 : w.commonGround → w.priorMerits = true → w.opportunity
  /-- [s7] 원문: "납세의무자에게 굳이 같은 사유로 정기과세처분 등에 대하여 별도의 전심절차를 거치게 하는 것은 가혹하므로" -/
  a3 : w.commonGround → w.priorMerits = true → w.harsh

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ExhaustOk w := by
  exact exhaustOk_of_excused w (.general hf.f3 (ha.a2 ha.a1 hf.f3) (ha.a3 ha.a1 hf.f3))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19951205
    priorMerits := true
    suitFiled := some 19921106
    suitAmended := some 19960122
    commonGround := True
    opportunity := True
    harsh := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, fun _ _ => trivial, fun _ _ => trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C96Nu17998
