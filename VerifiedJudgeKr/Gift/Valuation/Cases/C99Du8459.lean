import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2001-08-21 선고 99두8459 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-08-21_99두8459.md` (sha256 `c3229ec0e8b015b7…`).
문장 대장: `docs/inh60/ledger/99두8459.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C99Du8459

namespace I1

/-!
## 쟁점 99두8459-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "한국감정원의 감정이 위와 같은 요건을 충족하는 시가감정에 해당하는지 여부를 심리하여 그 평가방법의 적법 여부를 판단하였어야 함에도, 그러한 심리는 전혀 하지 아니한 채"

**미증명** (court_undetermined): 대법원은 순자산가액 평가에 공신력 있는 감정기관의 시가감정을 쓸 수 있다는 법리만 밝히고, 한국감정원의 감정이 그 요건을 충족하는 시가감정인지는 원심이 심리하지 않았다는 이유로 파기환송했다(s10). 피고의 평가방법이 적법한지에 관한 결론을 내지 않았다. 또 쟁점은 비상장주식의 보충적 평가에서 순자산가액을 이루는 법인 소유 토지의 가액 산정(구 시행령 제5조 제6항 제1호 (다)목)인데 규칙은 이 산식을 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1994. 12. 22. 법률 제4805호로 개정되어 1996. 12. 30. 법률 제5193호로 전문 개정되기 전의 것) 제9조 제2항" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "상속재산으로서 비상장주식인 미원모방 주식회사(이하 '미원모방'이라 한다)의 주식" -/
  f2 : w.cause = .inheritance
  /-- [s8] 원문: "비상장주식인 미원모방 주식회사" -/
  f3 : w.asset = .unlistedShare

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    asset := .unlistedShare }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99두8459-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s15] 원문: "피고가 이 사건 부과처분을 하면서 덕수기업 주식의 가액을 '1주당 최근 3년간 순손익액의 가중평균액'에 따라 계산한 것은 정당하다고 해야 할 것이다"

**미증명** (no_facts): Lawful w(보충적 평가)에는 시가를 산정하기 어려운 경우라는 것(HardToAssess w)과 보충적 평가방법을 법령대로 적용했다는 것(w.suppApplied)이 필요하다. 판결문에는 이 사건 주식의 시가를 산정하기 어렵다거나 시가로 볼 자료가 없다는 구절이 없다(s14는 법령 내용이다). 또 법원이 판단한 것은 다투어진 두 가지, 곧 1주당 최근 3년간 순손익액의 가중평균액에 의한 계산(s15)과 영업권 평가 산식(s16)이 위법하지 않다는 것뿐이고, 규칙은 구 시행령 제5조 제5항·제6항의 산식을 옮기지 않아(rule_gap) 이를 w.suppApplied(보충적 평가방법 전체를 법령대로 적용했다)로 옮기면 구절보다 더 말하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1994. 12. 22. 법률 제4805호로 개정되어 1996. 12. 30. 법률 제5193호로 전문 개정되기 전의 것) 제9조 제2항" -/
  f1 : w.act = some .old
  /-- [s16] 원문: "이 사건에서와 같이 상속개시일 전 3년 중 한 해에 고정자산의 처분으로 순이익이 크게 증가한 경우" -/
  f2 : w.cause = .inheritance
  /-- [s13] 원문: "비상장주식인 덕수기업 주식회사(이하 '덕수기업'이라 한다)의 주식을 평가하면서" -/
  f3 : w.asset = .unlistedShare
  /-- [s13] 원문: "영 제5조 제6항 제1호 (나)목 (2)의 산식에 의하여 덕수기업의 1주당 가액을 산정한 사실" -/
  f4 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    asset := .unlistedShare
    method := .supplementary }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C99Du8459
