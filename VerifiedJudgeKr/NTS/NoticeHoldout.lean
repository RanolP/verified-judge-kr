import VerifiedJudgeKr.NTS.Notice

/-!
# 납세고지의 방식과 하자 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/ntc9/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Notice.Holdout

open Verdict

/-- 78누143-2 (선고 19790313). 피고가 납세의무자를 '소외 조송미 외 2인'으로 표시하여 1976년도 수시분 증여세 2,138,183원을 1976. 3. 31.까지 납부하라는 납세고지서를 송달하고 원고들의 주식을 압류. 대법원은 과세처분으로 납세의무자가 확정되려면 적어도 그 납세의무자에 대한 납세의 고지가 있어야 하는데, 원고들을 납세의무자로 명시하지 않은 과세결정 및 고지서 발부만으로는 -/
def «78누143-2» : Facts := { date := 19760315, dueDate := some 19760331, issued := some true, year := some true, item := some true, amount := some true, dueStated := some true, identifiable := some false, recovery := some false, latePenaltyOnly := some false, posture := some .nullity }

/-- 83누22-1 (선고 19830426). 무효확인 청구 사건. 대법원은 납세고지서에 작성일자와 세액산출근거 기재를 누락한 경우 납세고지 자체가 위법하여 취소 대상이 되나 그 하자가 중대·명백하다고 할 수 없어 당연무효 사유는 아니라고 판단하고, 당연무효가 아니라고 한 원심을 정당하다고 함. holding 'lawful'은 '무효로 되지 않는다'는 뜻이며, 판결은 같은 하자가 취소사유임은 명시함. -/
def «83누22-1» : Facts := { date := 19830426, issued := some true, basis := some false, recovery := some false, latePenaltyOnly := some false, posture := some .nullity }

/-- 83누55-1 (선고 19830426). 대법원은 납세고지서에 세액산출근거를 누락시킨 경우 과세처분 자체가 위법하여 취소 대상이 되나 그 하자가 중대·명백하다고 할 수 없어 당연무효 사유는 아니라고 하고, 이 사건 부과처분을 당연무효로 볼 수 없다고 한 원심을 정당하다고 함. holding 'lawful'은 '무효로 되지 않는다'는 뜻. 고지일은 판결문에 없고 납세고지서 수령일이 1981. 5.  -/
def «83누55-1» : Facts := { date := 19830426, issued := some true, basis := some false, recovery := some false, latePenaltyOnly := some false, posture := some .nullity }

/-- 82누333-1 (선고 19830726). 원심이 납세고지서의 필요적 기재요건 누락을 이유로 부과처분을 취소한 것을 유지(피고 상고기각). 누락된 항목이 무엇인지는 대법원 판결문에 특정되어 있지 않다. 사후 보완통보로 치유되었다는 주장은 원심에서 주장하지 않은 새로운 사실이라 적법한 상고이유가 아니라고 하였고, 전심·소송에서 장기간 하자를 주장하지 않았거나 세금 상당액을 자진납부하였다고 하여 하자가 -/
def «82누333-1» : Facts := { date := 19830726, issued := some true, posture := some .revocation }

/-- 82누420-1 (선고 19830726). 원심 확정사실: 피고는 1978.7.5., 1978.7.8.(및 소 각하된 1978.8.17.) 과세처분을 하면서 납세고지서에 과세표준, 세율, 세액의 산출근거 등을 기재하지 않았고, 취소소송 계속 중인 1982.5.22.에야 이를 기재한 납세고지서를 다시 송달하였다(event_date는 첫 처분일만 적음). 대법원은 법인세법 등의 계산명세서 첨부 규정이  -/
def «82누420-1» : Facts := { date := 19780705, issued := some true, basis := some false, base := some false, rate := some false, special := some false, posture := some .revocation }

/-- 83누393-1 (선고 19840410). 원심은 납세고지서에 세액산출근거가 기재되지 않은 사실을 인정하면서도 지방세는 시가표준에 세율을 적용하면 바로 산출되는 단순한 것이어서 취소할 정도의 하자가 아니고, 부과처분 후인 1982.11.13. 산출근거 통지로 하자가 치유되었다고 판단. 대법원은 지방세법 제25조 제1항, 시행령 제8조가 강행규정이어서 산출근거가 기재되지 않은 납세고지는 위법하여 취소 -/
def «83누393-1» : Facts := { date := 19840410, issued := some true, basis := some false, posture := some .revocation }

/-- 84누116-1 (선고 19840509). 원심이 물품세 납세고지서에 세액의 산출근거가 기재되지 않은 사실을 확정하고 부과처분을 취소한 것을 정당하다고 하여 피고 상고기각. 원고가 나름대로 세액산출근거를 알았다는 사정은 위법성 판단에 영향이 없고, 국세기본법상 결정서 열람·등사권 규정이 국세징수법 제9조 제1항을 배제하지도 않는다고 판단. 1984.1.26. 보완통지(상고심에서의 새 주장)는 원심판 -/
def «84누116-1» : Facts := { date := 19840509, issued := some true, basis := some false, posture := some .revocation }

/-- 86누109-1 (선고 19860923). 피고는 수증자가 증여세·방위세를 체납하자 1984.9.19. 증여자인 원고에게 연대납부의무자임을 통지하고 1984.11.15. 원고 소유 토지를 압류. 원심은 시행령 제39조의 납부통지만 있었을 뿐 국세징수법 제9조에 따른 납세고지가 없어 적법한 과세처분이 없다고 판단하였고, 대법원은 과세처분이 증여자에게 적법하게 고지된 바 없어 효력이 발생할 수 없다고  -/
def «86누109-1» : Facts := { date := 19840919, accrual := some 19830913, issued := some false, posture := some .nullity }

/-- 85누56-1 (선고 19870512). 원심은 '납세고지서에 과세대상 목적물이 분명치 않아 과세근거를 밝히지 않았다'는 주장을 국세징수법 제9조 제1항의 기재사항이 아니라는 이유만으로 배척. 대법원은 상속세법 제25조의2, 시행령 제19조 제1항의 계산명세서 첨부 규정이 강행규정이고, 이 사건 납세고지서에 과세가액과 세액의 계산명세가 기재되어 있지 않으며 계산명세서를 첨부하였다고 볼 자료도 없어 -/
def «85누56-1» : Facts := { date := 19831115, issued := some true, special := some false, posture := some .revocation }

/-- 86누673-1 (선고 19870526). 피고는 1984.10.15. 상속세·방위세 총액을 상속분 비율에 따라 구분·특정하지 않은 채 납세의무자를 원고들로 표시하여 전액 납부하라는 납세고지서를 호주상속인 1인에게 송달. 원심은 나머지 원고들에게 송달되지 않았다는 이유로 당연무효라 하여 취소청구를 인용하였는데, 대법원은 개정 상속세법(1982.12.21. 법률 제3578호) 제25조의2, 시행령 제 -/
def «86누673-1» : Facts := { date := 19841015, accrual := some 19791223, issued := some true, amount := some true, perPerson := some .missing, posture := some .revocation }

/-- 87누545-1 (선고 19881122). 고지서 앞면에 납세의무자를 '강덕성 외 5인'으로, 이면에 나머지 5인의 이름을 부기하고 상속세 총액과 그 산출근거만 기재하였을 뿐 납세의무자별 세액과 계산내역은 기재하지 않은 고지서를 상속인 중 임의로 선택한 강덕성에게만 송달. 원심은 납세고지가 제대로 이루어지지 않았고 개별적 세액산출근거가 누락되어 적법하지 않다고 판단하였고, 대법원은 강덕성을 제외한  -/
def «87누545-1» : Facts := { date := 19881122, issued := some true, amount := some true, basis := some true, perPerson := some .missing, posture := some .revocation }

/-- 87누545-2 (선고 19881122). 대법원은 강덕성에 대하여는 송달의 효력이 있고, 공동상속인들이 개별적으로 납부할 세액과 계산명세를 특정하지 않은 위법은 취소할 수 있는 사유에 지나지 않으며 하자가 중대·명백하다고 할 수 없어 당연무효 사유는 아니라고 판단. 원심이 강덕성에 대한 상속세 부과처분을 당연무효라고 본 것은 무효에 관한 법리오해라 하여 이 부분 파기환송. 즉 '위법(취소사유)이나 -/
def «87누545-2» : Facts := { date := 19881122, issued := some true, amount := some true, basis := some true, perPerson := some .missing, posture := some .nullity }

/-- 88누7996-1 (선고 19891110). 피고 용산세무서장은 1986.5.29. 상속세·방위세를 부과하면서 '오직택 외 4인'으로 표시하고 총액과 그 산출근거만 기재하고 상속인 5인 각자의 세액과 계산명세를 기재하지 않은 납세고지서를 오직택 1인에게만 송달. 원심은 공동상속인별로 배분된 세액과 산출근거·계산명세를 기재하지 않은 하자로 처분이 위법하다고 하였고, 대법원은 국세징수법 제9조 및 상속세 -/
def «88누7996-1» : Facts := { date := 19860529, accrual := some 19810309, issued := some true, amount := some true, basis := some true, special := some false, perPerson := some .missing, posture := some .revocation }

/-- 88누7996-2 (선고 19891110). 원심은 '외 4인'이라고만 기재한 고지서를 오직택에게만 송달하였으므로 나머지 4인에 대하여는 부과처분이 있다고 보기 어렵다며 부존재확인청구를 인용. 대법원은 개정 상속세법(1982.12.21. 법률 제3578호) 제25조의2, 시행령 제19조 제2항에 따라 해당자 1인에 대한 통지 효력이 상속인 모두에게 미치고, '외 4인'이 나머지 상속인 4인을 가리킴이 -/
def «88누7996-2» : Facts := { date := 19860529, accrual := some 19810309, issued := some true, amount := some true, basis := some true, special := some false, identifiable := some true, perPerson := some .missing, posture := some .nullity }

/-- 90누4198-1 (선고 19901030). 원심 확정사실: 피고가 1986.5.29. 소외인과 원고들에 대한 상속세 및 방위세를 산출 결정한 다음, 원고들이 부담할 세액과 그 계산명세를 기재하지 않고 납세의무자를 '소외인 외 4인'으로 기재한 납세고지서를 소외인에게만 송달. 대법원은 이 납세고지서에 의한 원고들에 대한 부과처분이 위법하다고 본 원심을 정당하다고 하여 피고 상고기각. 판결문은 총세액· -/
def «90누4198-1» : Facts := { date := 19860529, issued := some true, perPerson := some .missing, posture := some .revocation }

/-- 90누8527-1 (선고 19910712). 국세징수법 제9조 제1항과 방위세법 제6조 제2호·법인세법 제37조·같은법시행령 제99조(과세표준과 세액의 계산명세서 첨부)를 전제로, 과세기간별로 귀속년도의 양도소득 총수입에 과세하는 특별부가세분 방위세는 귀속년도와 총과세표준만 기재하면 족하고 각 양도부동산의 양도차익까지 기재할 필요가 없다고 하여, 각 부동산의 양도차익이 고지서에 기재되지 않았어도 부과 -/
def «90누8527-1» : Facts := { date := 19910712, issued := some true, posture := some .revocation }

/-- 92누14083-1 (선고 19930427). 성명은 원고의 이름을 기재하였으나 납세자번호와 주소는 원고와 아무 관계없는 소외인의 것을 기재하여 원고에게 송달한 납세고지서는 그 자체의 기재로 납세의무자의 동일성을 식별할 수 없는 경우이므로 적법한 납세고지가 있었다고 볼 수 없고, 사후에 과세관청이 고지서상 납세의무자가 원고라고 확인해 주었더라도 효력이 보완되지 않는다고 하여 같은 취지의 원심을 지지하였 -/
def «92누14083-1» : Facts := { date := 19930427, issued := some true, identifiable := some false, posture := some .revocation }

/-- 93누3387-2 (선고 19930527). 납세고지서에 공동상속인들이 부담할 각 세액과 그 계산명세의 기재를 누락한 채 납세의무자를 '원고 1외 6인'으로 표기하고 과세금액은 상속세 총액을 기재하여 각자에게 송달한 사실을 인정하고 과세처분을 위법하다고 본 원심을 정당하다고 하였다(피고 상고 기각). amount_stated는 총액이 기재되었다는 뜻이고, 납세의무자별 세액은 어디에도 없었다. 판결은  -/
def «93누3387-2» : Facts := { date := 19930527, issued := some true, amount := some true, special := some false, perPerson := some .missing, posture := some .revocation }

/-- 92누13981-1 (선고 19930713). 과세대상 물건과 세목 및 세액만이 기재되고 과세표준이나 세율은 기재되지 않은 납세고지서를 발부하였으나, 그에 앞서 과세대상 물건, 과세표준액, 세율, 세액산출근거, 과세근거법령 등을 기재한 서면으로 지방세 과세예고를 한 사실이 인정되므로 고지서의 하자가 과세예고문에 의하여 보완되었다고 본 원심을 정당하다고 하였다(상고이유 제1점 배척). 판결은 파기환송되었 -/
def «92누13981-1» : Facts := { date := 19930713, issued := some true, item := some true, amount := some true, basis := some false, base := some false, rate := some false, priorGiven := some true, priorComplete := some true, posture := some .revocation }

/-- 92누17761-1 (선고 19930727). 1991.4.1.경 세액의 산출근거란 중 과세귀속연도를 1991년으로 (잘못) 기재한 납세고지서를 송달하였고, 원고의 1991.5.30.자 심사청구 이후인 1991.6.1.경 1990년으로 정정한다고 통지하였다. 처분에 앞서 1991.3.6. '1990년 귀속분 부가가치세 결정전 조사내용'을 통지하였고 원고가 이에 해명한 사실에 비추어, 잘못 기재만으로 불 -/
def «92누17761-1» : Facts := { date := 19910401, issued := some true, year := some false, priorGiven := some true, priorComplete := some true, posture := some .revocation }

/-- 94누9450-1 (선고 19941014). 피고는 조합을 납세의무자로 판단하고도 납세고지서의 성명·법인명란에 조합장인 원고 개인의 성명을, 사업장 주소란에 조합의 주소를 기재하고 송달받을 자를 원고로 표시하여 원고에게 송달하였다. 납세의무자의 확정은 고지서의 형식적 기재에 따라 객관적으로 판단하고 과세관청의 사후확인에 좌우되지 않는다고 하여, 이 사건 과세처분은 납세의무 없는 원고 개인에 대하여 부 -/
def «94누9450-1» : Facts := { date := 19941014, issued := some true, identifiable := some false, posture := some .revocation }

/-- 94누11156-2 (선고 19950714). 부과처분에 앞서 보낸 과세안내서에 납세고지서의 필요적 기재사항이 제대로 기재되어 있었다면 고지서에 기재사항 일부가 누락되었더라도 흠결이 보완되거나 하자가 치유될 수 있다고 하고, 원심이 (설시에 다소 적절하지 않은 점은 있으나) 같은 취지에서 이 사건 납세고지에 당연무효에 이를 만큼 중대·명백한 하자나 부과처분을 전부 취소하여야 할 위법사유가 없다고 판단한 -/
def «94누11156-2» : Facts := { date := 19950714, issued := some true, priorGiven := some true, priorComplete := some true, posture := some .revocation }

/-- 97누7233-2 (선고 19981027). 하나의 납세고지서에는 자산합산대상가족별 자산소득의 내용뿐 아니라 자산합산대상가족이 주된 소득자와 연대하여 납부할 세액도 구체적으로 부기하여야 하고 그 범위는 합산된 자산소득에 대한 세액에 한정된다고 하였다. 그런데도 연대납세의무가 합산 종합소득 전체 세액에 미친다고 보아 그 전체 세액만이 기재된 납세고지서의 송달만으로 원고에 대한 납세고지절차가 적법하다고  -/
def «97누7233-2» : Facts := { date := 19981027, accrual := some 19891231, issued := some true, amount := some true, special := some false, perPerson := some .missing, posture := some .revocation }

/-- 98두10738-1 (선고 19991126). 원심은 납세고지서에 과세표준과 세액의 산출근거가 기재된 사실이 인정된다는 이유로 계산명세서 미첨부 주장을 배척하였으나, 대법원은 증여세 납세고지서에는 세액의 산출근거 기재 외에 과세표준과 세액의 계산명세(과세가액 총액과 그 내역 등 구체적인 계산 경로)를 기재하거나 계산명세서를 첨부하여야 하는데, 기록상 이 사건 고지서에 그러한 기재·첨부가 없고 하자가 보 -/
def «98두10738-1» : Facts := { date := 19991126, issued := some true, basis := some true, base := some true, special := some false, priorGiven := some false, posture := some .revocation }

theorem «78누143-2_ok» : calibrated «78누143-2» = unlawful := by decide
theorem «83누22-1_ok» : calibrated «83누22-1» = lawful := by decide
theorem «83누55-1_ok» : calibrated «83누55-1» = lawful := by decide
theorem «82누333-1_fail» : calibrated «82누333-1» ≠ unlawful := by decide
theorem «82누420-1_ok» : calibrated «82누420-1» = unlawful := by decide
theorem «83누393-1_ok» : calibrated «83누393-1» = unlawful := by decide
theorem «84누116-1_ok» : calibrated «84누116-1» = unlawful := by decide
theorem «86누109-1_ok» : calibrated «86누109-1» = unlawful := by decide
theorem «85누56-1_ok» : calibrated «85누56-1» = unlawful := by decide
theorem «86누673-1_ok» : calibrated «86누673-1» = unlawful := by decide
theorem «87누545-1_ok» : calibrated «87누545-1» = unlawful := by decide
theorem «87누545-2_ok» : calibrated «87누545-2» = lawful := by decide
theorem «88누7996-1_ok» : calibrated «88누7996-1» = unlawful := by decide
theorem «88누7996-2_ok» : calibrated «88누7996-2» = lawful := by decide
theorem «90누4198-1_ok» : calibrated «90누4198-1» = unlawful := by decide
theorem «90누8527-1_ok» : calibrated «90누8527-1» = lawful := by decide
theorem «92누14083-1_ok» : calibrated «92누14083-1» = unlawful := by decide
theorem «93누3387-2_ok» : calibrated «93누3387-2» = unlawful := by decide
theorem «92누13981-1_ok» : calibrated «92누13981-1» = lawful := by decide
theorem «92누17761-1_ok» : calibrated «92누17761-1» = lawful := by decide
theorem «94누9450-1_ok» : calibrated «94누9450-1» = unlawful := by decide
theorem «94누11156-2_ok» : calibrated «94누11156-2» = lawful := by decide
theorem «97누7233-2_ok» : calibrated «97누7233-2» = unlawful := by decide
theorem «98두10738-1_ok» : calibrated «98두10738-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «78누143-2_literal_fails» : literal «78누143-2» ≠ unlawful := by decide
theorem «83누22-1_literal_fails» : literal «83누22-1» ≠ lawful := by decide
theorem «83누55-1_literal_fails» : literal «83누55-1» ≠ lawful := by decide
theorem «82누333-1_literal_fails» : literal «82누333-1» ≠ unlawful := by decide
theorem «82누420-1_literal» : literal «82누420-1» = unlawful := by decide
theorem «83누393-1_literal» : literal «83누393-1» = unlawful := by decide
theorem «84누116-1_literal» : literal «84누116-1» = unlawful := by decide
theorem «86누109-1_literal» : literal «86누109-1» = unlawful := by decide
theorem «85누56-1_literal_fails» : literal «85누56-1» ≠ unlawful := by decide
theorem «86누673-1_literal_fails» : literal «86누673-1» ≠ unlawful := by decide
theorem «87누545-1_literal_fails» : literal «87누545-1» ≠ unlawful := by decide
theorem «87누545-2_literal» : literal «87누545-2» = lawful := by decide
theorem «88누7996-1_literal_fails» : literal «88누7996-1» ≠ unlawful := by decide
theorem «88누7996-2_literal» : literal «88누7996-2» = lawful := by decide
theorem «90누4198-1_literal_fails» : literal «90누4198-1» ≠ unlawful := by decide
theorem «90누8527-1_literal» : literal «90누8527-1» = lawful := by decide
theorem «92누14083-1_literal_fails» : literal «92누14083-1» ≠ unlawful := by decide
theorem «93누3387-2_literal_fails» : literal «93누3387-2» ≠ unlawful := by decide
theorem «92누13981-1_literal_fails» : literal «92누13981-1» ≠ lawful := by decide
theorem «92누17761-1_literal_fails» : literal «92누17761-1» ≠ lawful := by decide
theorem «94누9450-1_literal_fails» : literal «94누9450-1» ≠ unlawful := by decide
theorem «94누11156-2_literal» : literal «94누11156-2» = lawful := by decide
theorem «97누7233-2_literal_fails» : literal «97누7233-2» ≠ unlawful := by decide
theorem «98두10738-1_literal_fails» : literal «98두10738-1» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("78누143-2", «78누143-2», unlawful),
  ("83누22-1", «83누22-1», lawful),
  ("83누55-1", «83누55-1», lawful),
  ("82누333-1", «82누333-1», unlawful),
  ("82누420-1", «82누420-1», unlawful),
  ("83누393-1", «83누393-1», unlawful),
  ("84누116-1", «84누116-1», unlawful),
  ("86누109-1", «86누109-1», unlawful),
  ("85누56-1", «85누56-1», unlawful),
  ("86누673-1", «86누673-1», unlawful),
  ("87누545-1", «87누545-1», unlawful),
  ("87누545-2", «87누545-2», lawful),
  ("88누7996-1", «88누7996-1», unlawful),
  ("88누7996-2", «88누7996-2», lawful),
  ("90누4198-1", «90누4198-1», unlawful),
  ("90누8527-1", «90누8527-1», lawful),
  ("92누14083-1", «92누14083-1», unlawful),
  ("93누3387-2", «93누3387-2», unlawful),
  ("92누13981-1", «92누13981-1», lawful),
  ("92누17761-1", «92누17761-1», lawful),
  ("94누9450-1", «94누9450-1», unlawful),
  ("94누11156-2", «94누11156-2», lawful),
  ("97누7233-2", «97누7233-2», unlawful),
  ("98두10738-1", «98두10738-1», unlawful)
]

end VJK.NTS.Notice.Holdout
