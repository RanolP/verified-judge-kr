import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2024-06-27 선고 2021두39997 (법인세경정청구거부처분취소소송[당초신고에 대한 경정청구거부처분 취소소송에서 불복기간이 도과된 증액경정처분의 위법사유를 주장할 수 있는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-06-27_2021두39997.md` (sha256 `d3625986a3dd0f96…`).
문장 대장: `docs/nts45/ledger/2021두39997.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2021Du39997

namespace I1

/-!
## 쟁점 2021두39997-1 — 검증용(사후 검증)

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s23] 원문: "원고는 이 사건 거부처분 취소소송에서 증액경정처분에 대한 불복기간의 경과 여부와 상관없이 당초 신고에 대한 과다신고사유뿐만 아니라 피고의 증액경정사유도 함께 주장하여 다툴 수 있다고 보아 이 사건 거부처분을 위법하다고 판단한 것은 정당하다"

**미증명** (rule_gap): 법원의 결론은 (1) 증액경정처분에 불복기간 안에 다투지 않았어도 5년의 경정청구기간 안에서는 경정청구권 행사에 영향이 없고, (2) 감액경정청구 거부처분 취소소송에서 과다신고사유뿐 아니라 증액경정사유도 공격방어방법으로 함께 주장할 수 있다는 것이다(s19~s21, s23). (2)의 심판대상·공격방어방법 법리는 규칙에 없다. (1)을 OrdinaryTimely w로 옮기려 해도 판결문에 법정신고기한을 말하는 구절이 없다('2015. 3. 31. … 신고·납부하였다'만 있고 그날이 기한인지, 기한 내 신고인지 적지 않았다). 그래서 due·filing을 옮기지 못했다. 청구가 증가된 부분만을 구한 것이 아니어서 단서(ProvisoApplies)가 적용되지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2014 사업연도 법인세 554,866,321원을 신고·납부하였다" -/
  f1 : w.taxYear = some 2014
  /-- [s13] 원문: "2014 사업연도 법인세" -/
  f2 : w.levy = .corporate
  /-- [s14] 원문: "피고는 2015. 12. 22. 원고에게 간주외국납부세액을 공제한 것이 부당하다는 등의 사유로 2014 사업연도 법인세 2,290,534,244원(가산세 포함)을 증액하는 내용의 증액경정처분을 하였다" -/
  f3 : w.increaseDate = some 20151222
  /-- [s15] 원문: "원고는 2016. 7. 20. 피고에게" -/
  f4 : w.claimDate = some 20160720
  /-- [s15] 원문: "2014 사업연도 법인세 554,866,321원의 환급을 구하는 경정청구를 하였으나" -/
  f5 : w.increasedOnly = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ ProvisoApplies w := by
  intro ⟨_, h, _⟩
  simp [hf.f5] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxYear := some 2014
    levy := .corporate
    increaseDate := some 20151222
    claimDate := some 20160720
    increasedOnly := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2021Du39997
