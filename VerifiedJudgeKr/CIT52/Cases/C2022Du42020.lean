import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2026-08-12 선고 2022두42020 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-08-12_2022두42020.md` (sha256 `fa64cbec17b429a7…`).
문장 대장: `docs/cit52/ledger/2022두42020.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2022Du42020

namespace I4

/-!
## 쟁점 2022두42020-4 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다
[s47] 원문: "원심의 이러한 판단은 정당하고, 거기에 상고이유 주장과 같이 부당행위계산 부인의 판단 기준에 관한 법리를 오해하여 필요한 심리를 다하지 않음으로써 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 법원은 부당행위계산 부인 사유의 증명책임이 과세관청에 있는데(s46) 피고가 낸 증거만으로는 사외협력사 거래단가가 시가라거나 경제적 합리성이 결여되었다고 인정하기 어렵다는 이유로 부인하지 않았다. 규칙에는 증명책임이 없어 '증명 부족'에서 ¬ Denied w를 끌어낼 수 없다. '인정하기 어렵다'는 것은 '시가보다 높지 않다'(¬ Above w)나 '경제적 합리성이 있다'(w.rational)는 판단이 아니어서 전제로 받지 않았다. 설계용역비 액수, 비교 단가, 주식회사 □□와의 특수관계 내용을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2018. 12. 24. 법률 제16008호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 16008
  /-- [m1] 원문: "구 법인세법 시행령(2016. 2. 12. 대통령령 제26981호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 26981
  /-- [s46] 원문: "원고가 위 회사에 이 사건 설계용역비를 지급한 행위" -/
  f3 : w.form = .borrowing

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16008
    decreeBefore := some 26981
    form := .borrowing }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I4

end VJK.CIT52.Cases.C2022Du42020
