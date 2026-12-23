import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-09-26 선고 2013다205624 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-09-26_2013다205624.md` (sha256 `847471683e083300…`).
문장 대장: `docs/tort766/ledger/2013다205624.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da205624

namespace I1

/-!
## 쟁점 2013다205624-1 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s15] 원문: "소멸시효 항변권의 행사가 신의성실의 원칙에 반하는 특별한 사정에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 진실규명결정이 시효를 원용하지 않을 것 같은 신뢰를 준 경우에 해당한다는 법리만 밝히고, 소 제기가 상당한 기간 안이었는지는 원심이 심리하지 않았다며 파기환송했다(s13은 '상당한 기간 내에 … 제기한 것으로 볼 경우'라는 가정이다). 소 제기일은 '그로부터 1년 6개월여가 지난 시점'(s12)이라고만 적혀 있어 날짜로 옮길 수 없고, 피고가 국가라는 인정사실 구절도 없다(당사자 표시 s2와 법리 문장 s11뿐). s7의 '2000. 8. 19.경이나 2000. 11. 30.경 이후에는 객관적인 장애가 있었다고 보기 어렵다'는 판단은 두 날짜 가운데 어느 날인지 정하지 않아 barLiftedOn으로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "과거사위원회는 2009. 12. 15. 원고를 위법한 공권력 행사에 의한 인권침해에 해당하는 이 사건 불법행위의 피해자로 확인하는 진실규명결정을 한 사실" -/
  f1 : w.truthFindingDate = some 20091215

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    truthFindingDate := some 20091215 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2013Da205624
