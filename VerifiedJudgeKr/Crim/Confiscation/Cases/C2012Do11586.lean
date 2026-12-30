import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2013-05-23 선고 2012도11586 (성매매알선등 행위의 처벌에 관한 법률 위반(성매매알선등))

원문: precedent-kr `형사/대법원/대법원_2013-05-23_2012도11586.md` (sha256 `0e57ee0e40aa062b…`).
문장 대장: `docs/confisc48/ledger/2012도11586.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2012Do11586

namespace I1

/-!
## 쟁점 2012도11586-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s11] 원문: "이 사건 부동산을 몰수한 조치는 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (vocab_gap): 판결은 형법 제48조 제1항 제1호와 범죄수익은닉규제법 제8조 제1항을 함께 들었고, 이 부동산에 어느 조항을 적용했는지 말하지 않았다. 성매매에 제공되는 사실을 알면서 건물 등을 제공한 죄에 관계된 자금 또는 재산(같은 법 제2조 제2호 나목 1), s8)에 해당한다는 것은 법리 문장(s8)으로만 나온다(규칙에는 .listedFund로 있다). 형법 제48조로 보더라도 특별법과의 관계(w.special)를 말한 구절이 없다. 근거 조항과 무관하게 성립하는 물건·제공·공범자 소유의 요건만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 부동산은 5층 건물인데" -/
  f1 : w.asset = some .tangible
  /-- [s11] 원문: "약 1년 동안 성매매알선 등 행위에 제공하였고" -/
  f2 : w.link = some .usedDuring
  /-- [s11] 원문: "공소외인은 처음부터 성매매알선 등 행위를 하기 위하여 원심 판시 이 사건 부동산(이하 ‘이 사건 부동산’이라 한다)을 취득하여 피고인에게 명의신탁한 후" -/
  f3 : w.owner = some .defendant ∨ w.owner = some .accomplice

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IsThing w ∧ Provided w ∧ OwnerOk w := by
  exact ⟨Or.inl hf.f1, Or.inl hf.f2, hf.f3.elim Or.inl (fun h => Or.inr (Or.inl h))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .tangible
    link := some .usedDuring
    owner := some .accomplice }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2012Do11586
