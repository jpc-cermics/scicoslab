/* Include files */
#include "LMdap_Library_NCS_sfun.h"
#include "c5_LMdap_Library_NCS.h"
#define CHARTINSTANCE_CHARTNUMBER       (chartInstance->chartNumber)
#define CHARTINSTANCE_INSTANCENUMBER    (chartInstance->instanceNumber)
#include "LMdap_Library_NCS_sfun_debug_macros.h"

/* Type Definitions */

/* Named Constants */
#define c5_IN_NO_ACTIVE_CHILD           (0)
#define c5_IN_Wait_for_stable_rate      (8)
#define c5_IN_Start                     (7)
#define c5_IN_Fire_region_1             (3)
#define c5_IN_Coast_region_2            (2)
#define c5_IN_Skip_a_Sample_2           (6)
#define c5_IN_Skip_a_Sample_1           (5)
#define c5_IN_Coast_region_1            (1)
#define c5_IN_Fire_region_2             (4)

/* Variable Declarations */

/* Variable Definitions */

/* Function Declarations */
static void initialize_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void
initialize_params_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void enable_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void disable_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void finalize_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void sf_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void
c5_chartstep_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void c5_Fire_region_1(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void c5_Coast_region_2(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void c5_Coast_region_1(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void c5_Fire_region_2(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void init_script_number_translation(uint32_T c5_machineNumber, uint32_T
 c5_chartNumber);
static void init_test_point_addr_map(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void **get_test_point_address_map(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static rtwCAPI_ModelMappingInfo
*get_test_point_mapping_info(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void init_dsm_address_info(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance);

/* Function Definitions */
static void initialize_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
  real_T *c5_jets;
  real_T *c5_enable;
  real_T *c5_ton;
  c5_jets = (real_T *)ssGetOutputPortSignal(chartInstance->S, 1);
  c5_enable = (real_T *)ssGetOutputPortSignal(chartInstance->S, 2);
  c5_ton = (real_T *)ssGetOutputPortSignal(chartInstance->S, 3);
  _sfTime_ = (real_T)ssGetT(chartInstance->S);
  chartInstance->c5_tp_Coast_region_1 = 0U;
  chartInstance->c5_tp_Coast_region_2 = 0U;
  chartInstance->c5_tp_Fire_region_1 = 0U;
  chartInstance->c5_tp_Fire_region_2 = 0U;
  chartInstance->c5_tp_Skip_a_Sample_1 = 0U;
  chartInstance->c5_tp_Skip_a_Sample_2 = 0U;
  chartInstance->c5_tp_Start = 0U;
  chartInstance->c5_tp_Wait_for_stable_rate = 0U;
  chartInstance->c5_is_active_c5_LMdap_Library_NCS = 0U;
  chartInstance->c5_is_c5_LMdap_Library_NCS = 0U;
  chartInstance->c5_count = 0.0;
  if(!((boolean_T)cdrGetOutputPortReusable(chartInstance->S, 1) != 0)) {
    *c5_jets = 0.0;
  }
  if(!((boolean_T)cdrGetOutputPortReusable(chartInstance->S, 2) != 0)) {
    *c5_enable = 0.0;
  }
  if(!((boolean_T)cdrGetOutputPortReusable(chartInstance->S, 3) != 0)) {
    *c5_ton = 0.0;
  }
}

static void
initialize_params_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
  real_T c5_d0;
  real_T c5_d1;
  sf_set_error_prefix_string("Stateflow Runtime Error (chart): Error evaluating data 'tmin' in the parent workspace.\n");
  sf_mex_import(sf_mex_get_sfun_param(chartInstance->S, 1, 0),
   "sf_mex_get_sfun_param", &c5_d0, 0, 0, 0U, 0, 0);
  chartInstance->c5_tmin = c5_d0;
  sf_set_error_prefix_string("Stateflow Runtime Error (chart): ");
  sf_set_error_prefix_string("Stateflow Runtime Error (chart): Error evaluating data 'delt' in the parent workspace.\n");
  sf_mex_import(sf_mex_get_sfun_param(chartInstance->S, 0, 0),
   "sf_mex_get_sfun_param", &c5_d1, 0, 0, 0U, 0, 0);
  chartInstance->c5_delt = c5_d1;
  sf_set_error_prefix_string("Stateflow Runtime Error (chart): ");
}

static void enable_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
}

static void disable_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
}

static void finalize_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
}

static void sf_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
  int32_T c5_i0;
  uint8_T c5_previousEvent;
  real_T *c5_Nofjets;
  real_T *c5_jets;
  real_T *c5_enable;
  real_T *c5_ton;
  real_T *c5_Firefct1;
  real_T *c5_Coastfct1;
  real_T *c5_Firefct2;
  real_T *c5_Coastfct2;
  real_T *c5_tjcalc1;
  real_T *c5_tjcalc;
  real_T (*c5_e)[2];
  c5_jets = (real_T *)ssGetOutputPortSignal(chartInstance->S, 1);
  c5_tjcalc = (real_T *)ssGetInputPortSignal(chartInstance->S, 7);
  c5_Coastfct1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 3);
  c5_tjcalc1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 6);
  c5_enable = (real_T *)ssGetOutputPortSignal(chartInstance->S, 2);
  c5_Coastfct2 = (real_T *)ssGetInputPortSignal(chartInstance->S, 5);
  c5_Nofjets = (real_T *)ssGetInputPortSignal(chartInstance->S, 0);
  c5_ton = (real_T *)ssGetOutputPortSignal(chartInstance->S, 3);
  c5_Firefct2 = (real_T *)ssGetInputPortSignal(chartInstance->S, 4);
  c5_Firefct1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 2);
  c5_e = (real_T (*)[2])ssGetInputPortSignal(chartInstance->S, 1);
  _sfTime_ = (real_T)ssGetT(chartInstance->S);
  _SFD_DATA_RANGE_CHECK(*c5_Nofjets, 8U);
  _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
  for(c5_i0 = 0; c5_i0 < 2; c5_i0 = c5_i0 + 1) {
    _SFD_DATA_RANGE_CHECK((*c5_e)[c5_i0], 6U);
  }
  _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
  _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
  _SFD_DATA_RANGE_CHECK(*c5_Firefct1, 11U);
  _SFD_DATA_RANGE_CHECK(*c5_Coastfct1, 12U);
  _SFD_DATA_RANGE_CHECK(*c5_Firefct2, 1U);
  _SFD_DATA_RANGE_CHECK(*c5_Coastfct2, 2U);
  _SFD_DATA_RANGE_CHECK(*c5_tjcalc1, 4U);
  _SFD_DATA_RANGE_CHECK(*c5_tjcalc, 13U);
  _SFD_DATA_RANGE_CHECK(chartInstance->c5_tmin, 10U);
  _SFD_DATA_RANGE_CHECK(chartInstance->c5_delt, 5U);
  _SFD_DATA_RANGE_CHECK(chartInstance->c5_count, 7U);
  c5_previousEvent = _sfEvent_;
  _sfEvent_ = CALL_EVENT;
  c5_chartstep_c5_LMdap_Library_NCS(chartInstance);
  _sfEvent_ = c5_previousEvent;
  sf_debug_check_for_state_inconsistency(_LMdap_Library_NCSMachineNumber_,
   chartInstance->chartNumber, chartInstance->instanceNumber);
}

static void
c5_chartstep_c5_LMdap_Library_NCS(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
  real_T *c5_Firefct2;
  real_T *c5_Coastfct2;
  real_T *c5_Firefct1;
  real_T *c5_Coastfct1;
  real_T *c5_jets;
  real_T *c5_ton;
  real_T *c5_enable;
  real_T *c5_Nofjets;
  real_T *c5_tjcalc;
  real_T *c5_tjcalc1;
  real_T (*c5_e)[2];
  c5_jets = (real_T *)ssGetOutputPortSignal(chartInstance->S, 1);
  c5_tjcalc = (real_T *)ssGetInputPortSignal(chartInstance->S, 7);
  c5_Coastfct1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 3);
  c5_tjcalc1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 6);
  c5_enable = (real_T *)ssGetOutputPortSignal(chartInstance->S, 2);
  c5_Coastfct2 = (real_T *)ssGetInputPortSignal(chartInstance->S, 5);
  c5_Nofjets = (real_T *)ssGetInputPortSignal(chartInstance->S, 0);
  c5_ton = (real_T *)ssGetOutputPortSignal(chartInstance->S, 3);
  c5_Firefct2 = (real_T *)ssGetInputPortSignal(chartInstance->S, 4);
  c5_Firefct1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 2);
  c5_e = (real_T (*)[2])ssGetInputPortSignal(chartInstance->S, 1);
  _SFD_CC_CALL(CHART_ENTER_DURING_FUNCTION_TAG,0);
  if(chartInstance->c5_is_active_c5_LMdap_Library_NCS == 0) {
    _SFD_CC_CALL(CHART_ENTER_ENTRY_FUNCTION_TAG,0);
    chartInstance->c5_is_active_c5_LMdap_Library_NCS = 1U;
    _SFD_CC_CALL(EXIT_OUT_OF_FUNCTION_TAG,0);
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,11);
    _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,11);
    chartInstance->c5_count = 2.0;
    _SFD_DATA_RANGE_CHECK(chartInstance->c5_count, 7U);
    chartInstance->c5_is_c5_LMdap_Library_NCS =
      (uint8_T)c5_IN_Wait_for_stable_rate;
    _SFD_CS_CALL(STATE_ACTIVE_TAG,6);
    chartInstance->c5_tp_Wait_for_stable_rate = 1U;
  } else {
    switch(chartInstance->c5_is_c5_LMdap_Library_NCS) {
     case c5_IN_Coast_region_1:
      CV_CHART_EVAL(0,0,1);
      c5_Coast_region_1(chartInstance);
      break;
     case c5_IN_Coast_region_2:
      CV_CHART_EVAL(0,0,2);
      c5_Coast_region_2(chartInstance);
      break;
     case c5_IN_Fire_region_1:
      CV_CHART_EVAL(0,0,3);
      c5_Fire_region_1(chartInstance);
      break;
     case c5_IN_Fire_region_2:
      CV_CHART_EVAL(0,0,4);
      c5_Fire_region_2(chartInstance);
      break;
     case c5_IN_Skip_a_Sample_1:
      CV_CHART_EVAL(0,0,5);
      _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,7);
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,8);
      if(CV_TRANSITION_EVAL(8U,
        (int32_T)_SFD_CCP_CALL(8,0,((chartInstance->c5_count == 0.0)!=0))) != 0U
       != 0) {
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,8);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,7);
        chartInstance->c5_tp_Skip_a_Sample_1 = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,7);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,7);
        chartInstance->c5_is_c5_LMdap_Library_NCS =
          (uint8_T)c5_IN_Coast_region_1;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,3);
        chartInstance->c5_tp_Coast_region_1 = 1U;
        *c5_jets = 0.0;
        _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
        *c5_ton = 0.0;
        _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
        *c5_enable = 0.0;
        _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
      } else {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,15);
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,15);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,7);
        chartInstance->c5_tp_Skip_a_Sample_1 = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,7);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,7);
        *c5_ton = *c5_ton - chartInstance->c5_delt;
        _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
        chartInstance->c5_is_c5_LMdap_Library_NCS =
          (uint8_T)c5_IN_Skip_a_Sample_1;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,7);
        chartInstance->c5_tp_Skip_a_Sample_1 = 1U;
        chartInstance->c5_count = chartInstance->c5_count - 1.0;
        _SFD_DATA_RANGE_CHECK(chartInstance->c5_count, 7U);
      }
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,7);
      break;
     case c5_IN_Skip_a_Sample_2:
      CV_CHART_EVAL(0,0,6);
      _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,1);
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,7);
      if(CV_TRANSITION_EVAL(7U,
        (int32_T)_SFD_CCP_CALL(7,0,((chartInstance->c5_count == 0.0)!=0))) != 0U
       != 0) {
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,7);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,1);
        chartInstance->c5_tp_Skip_a_Sample_2 = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,1);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,1);
        chartInstance->c5_is_c5_LMdap_Library_NCS =
          (uint8_T)c5_IN_Coast_region_2;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,0);
        chartInstance->c5_tp_Coast_region_2 = 1U;
        *c5_jets = 0.0;
        _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
        *c5_ton = 0.0;
        _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
        *c5_enable = 0.0;
        _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
      } else {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,12);
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,12);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,1);
        chartInstance->c5_tp_Skip_a_Sample_2 = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,1);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,1);
        *c5_ton = *c5_ton - chartInstance->c5_delt;
        _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
        chartInstance->c5_is_c5_LMdap_Library_NCS =
          (uint8_T)c5_IN_Skip_a_Sample_2;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,1);
        chartInstance->c5_tp_Skip_a_Sample_2 = 1U;
        chartInstance->c5_count = chartInstance->c5_count - 1.0;
        _SFD_DATA_RANGE_CHECK(chartInstance->c5_count, 7U);
      }
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,1);
      break;
     case c5_IN_Start:
      CV_CHART_EVAL(0,0,7);
      _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,5);
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,1);
      if(CV_TRANSITION_EVAL(1U, ((_SFD_CCP_CALL(1,0,(((*c5_e)[1] < 0.0)!=0)) !=
          0) && (_SFD_CCP_CALL(1,1,((*c5_Firefct2 < 0.0)!=0)) != 0))
        || ((_SFD_CCP_CALL(1,2,(((*c5_e)[1] > 0.0)!=0)) != 0) &&
         (_SFD_CCP_CALL(1,3,((*c5_Coastfct2 > 0.0)!=0)) != 0))) != 0U != 0) {
        if(sf_debug_transition_conflict_check_enabled()) {
          unsigned int transitionList[4];
          unsigned int numTransitions=1;
          transitionList[0] = 1;
          sf_debug_transition_conflict_check_begin();
          if(((*c5_e)[1] > 0.0) && (*c5_Coastfct2 >= 0.0) && (*c5_Firefct1 <
            0.0)) {
            transitionList[numTransitions] = 18;
            numTransitions++;
          }
          if((((*c5_e)[1] > 0.0) && (*c5_Firefct1 > 0.0)) || (((*c5_e)[1] < 0.0)
            && (*c5_Coastfct1 < 0.0))) {
            transitionList[numTransitions] = 19;
            numTransitions++;
          }
          if(((*c5_e)[1] < 0.0) && (*c5_Coastfct1 <= 0.0) && (*c5_Firefct2 >
            0.0)) {
            transitionList[numTransitions] = 16;
            numTransitions++;
          }
          sf_debug_transition_conflict_check_end();
          if(numTransitions>1) {
            _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
          }
        }
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,1);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,5);
        chartInstance->c5_tp_Start = 0U;
        chartInstance->c5_is_c5_LMdap_Library_NCS =
          (uint8_T)c5_IN_NO_ACTIVE_CHILD;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,5);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,5);
        chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_Fire_region_2;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,4);
        chartInstance->c5_tp_Fire_region_2 = 1U;
        *c5_jets = *c5_Nofjets;
        _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
        *c5_ton = *c5_tjcalc - *c5_tjcalc1;
        _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
      } else {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,18);
        if(CV_TRANSITION_EVAL(18U, (_SFD_CCP_CALL(18,0,(((*c5_e)[1] > 0.0)!=0))
           != 0) && (_SFD_CCP_CALL(18,1,((*c5_Coastfct2 >= 0.0)!=0))
           != 0) && (_SFD_CCP_CALL(18,2,((*c5_Firefct1 < 0.0)!=0)) != 0)) != 0U
         != 0) {
          if(sf_debug_transition_conflict_check_enabled()) {
            unsigned int transitionList[3];
            unsigned int numTransitions=1;
            transitionList[0] = 18;
            sf_debug_transition_conflict_check_begin();
            if((((*c5_e)[1] > 0.0) && (*c5_Firefct1 > 0.0)) || (((*c5_e)[1] <
               0.0) && (*c5_Coastfct1 < 0.0))) {
              transitionList[numTransitions] = 19;
              numTransitions++;
            }
            if(((*c5_e)[1] < 0.0) && (*c5_Coastfct1 <= 0.0) && (*c5_Firefct2 >
              0.0)) {
              transitionList[numTransitions] = 16;
              numTransitions++;
            }
            sf_debug_transition_conflict_check_end();
            if(numTransitions>1) {
              _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
            }
          }
          _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,18);
          _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,5);
          chartInstance->c5_tp_Start = 0U;
          chartInstance->c5_is_c5_LMdap_Library_NCS =
            (uint8_T)c5_IN_NO_ACTIVE_CHILD;
          _SFD_CS_CALL(STATE_INACTIVE_TAG,5);
          _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,5);
          chartInstance->c5_is_c5_LMdap_Library_NCS =
            (uint8_T)c5_IN_Coast_region_2;
          _SFD_CS_CALL(STATE_ACTIVE_TAG,0);
          chartInstance->c5_tp_Coast_region_2 = 1U;
          *c5_jets = 0.0;
          _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
          *c5_ton = 0.0;
          _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
          *c5_enable = 0.0;
          _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
        } else {
          _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,19);
          if(CV_TRANSITION_EVAL(19U, ((_SFD_CCP_CALL(19,0,(((*c5_e)[1] >
                 0.0)!=0)) != 0) && (_SFD_CCP_CALL(19,1,((*c5_Firefct1 >
                 0.0)!=0)) !=
              0)) || ((_SFD_CCP_CALL(19,2,(((*c5_e)[1] < 0.0)!=0)) != 0) &&
             (_SFD_CCP_CALL(19,3,((*c5_Coastfct1 < 0.0)!=0)) != 0))) != 0U != 0)
          {
            if(sf_debug_transition_conflict_check_enabled()) {
              unsigned int transitionList[2];
              unsigned int numTransitions=1;
              transitionList[0] = 19;
              sf_debug_transition_conflict_check_begin();
              if(((*c5_e)[1] < 0.0) && (*c5_Coastfct1 <= 0.0) && (*c5_Firefct2 >
                0.0)) {
                transitionList[numTransitions] = 16;
                numTransitions++;
              }
              sf_debug_transition_conflict_check_end();
              if(numTransitions>1) {
                _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
              }
            }
            _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,19);
            _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,5);
            chartInstance->c5_tp_Start = 0U;
            chartInstance->c5_is_c5_LMdap_Library_NCS =
              (uint8_T)c5_IN_NO_ACTIVE_CHILD;
            _SFD_CS_CALL(STATE_INACTIVE_TAG,5);
            _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,5);
            chartInstance->c5_is_c5_LMdap_Library_NCS =
              (uint8_T)c5_IN_Fire_region_1;
            _SFD_CS_CALL(STATE_ACTIVE_TAG,2);
            chartInstance->c5_tp_Fire_region_1 = 1U;
            *c5_jets = -(*c5_Nofjets);
            _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
            *c5_ton = *c5_tjcalc + *c5_tjcalc1;
            _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
          } else {
            _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,16);
            if(CV_TRANSITION_EVAL(16U, (_SFD_CCP_CALL(16,0,(((*c5_e)[1] <
                  0.0)!=0)) != 0) && (_SFD_CCP_CALL(16,1,((*c5_Coastfct1 <=
                  0.0)!=0))
               != 0) && (_SFD_CCP_CALL(16,2,((*c5_Firefct2 > 0.0)!=0)) != 0)) !=
             0U != 0) {
              _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,16);
              _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,5);
              chartInstance->c5_tp_Start = 0U;
              chartInstance->c5_is_c5_LMdap_Library_NCS =
                (uint8_T)c5_IN_NO_ACTIVE_CHILD;
              _SFD_CS_CALL(STATE_INACTIVE_TAG,5);
              _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,5);
              chartInstance->c5_is_c5_LMdap_Library_NCS =
                (uint8_T)c5_IN_Coast_region_1;
              _SFD_CS_CALL(STATE_ACTIVE_TAG,3);
              chartInstance->c5_tp_Coast_region_1 = 1U;
              *c5_jets = 0.0;
              _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
              *c5_ton = 0.0;
              _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
              *c5_enable = 0.0;
              _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
            }
          }
        }
      }
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,5);
      break;
     case c5_IN_Wait_for_stable_rate:
      CV_CHART_EVAL(0,0,8);
      _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,6);
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,10);
      if(CV_TRANSITION_EVAL(10U,
        (int32_T)_SFD_CCP_CALL(10,0,((chartInstance->c5_count == 0.0)!=0))) !=
       0U != 0) {
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,10);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,6);
        chartInstance->c5_tp_Wait_for_stable_rate = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,6);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,6);
        chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_Start;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,5);
        chartInstance->c5_tp_Start = 1U;
      } else {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,20);
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,20);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,6);
        chartInstance->c5_tp_Wait_for_stable_rate = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,6);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,6);
        chartInstance->c5_count = chartInstance->c5_count - 1.0;
        _SFD_DATA_RANGE_CHECK(chartInstance->c5_count, 7U);
        chartInstance->c5_is_c5_LMdap_Library_NCS =
          (uint8_T)c5_IN_Wait_for_stable_rate;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,6);
        chartInstance->c5_tp_Wait_for_stable_rate = 1U;
      }
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,6);
      break;
     default:
      CV_CHART_EVAL(0,0,0);
      chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_NO_ACTIVE_CHILD;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,3);
      break;
    }
  }
  _SFD_CC_CALL(EXIT_OUT_OF_FUNCTION_TAG,0);
}

static void c5_Fire_region_1(SFc5_LMdap_Library_NCSInstanceStruct *chartInstance)
{
  real_T *c5_Coastfct1;
  real_T *c5_ton;
  real_T *c5_enable;
  real_T *c5_Nofjets;
  real_T *c5_jets;
  real_T *c5_tjcalc;
  real_T *c5_tjcalc1;
  real_T (*c5_e)[2];
  c5_jets = (real_T *)ssGetOutputPortSignal(chartInstance->S, 1);
  c5_tjcalc = (real_T *)ssGetInputPortSignal(chartInstance->S, 7);
  c5_Coastfct1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 3);
  c5_tjcalc1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 6);
  c5_enable = (real_T *)ssGetOutputPortSignal(chartInstance->S, 2);
  c5_Nofjets = (real_T *)ssGetInputPortSignal(chartInstance->S, 0);
  c5_ton = (real_T *)ssGetOutputPortSignal(chartInstance->S, 3);
  c5_e = (real_T (*)[2])ssGetInputPortSignal(chartInstance->S, 1);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,2);
  _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,17);
  if(CV_TRANSITION_EVAL(17U, (_SFD_CCP_CALL(17,0,(((*c5_e)[1] < 0.0)!=0)) != 0)
    && (_SFD_CCP_CALL(17,1,((*c5_Coastfct1 <= 0.0)!=0))
     != 0)) != 0U != 0) {
    if(sf_debug_transition_conflict_check_enabled()) {
      unsigned int transitionList[2];
      unsigned int numTransitions=1;
      transitionList[0] = 17;
      sf_debug_transition_conflict_check_begin();
      if(*c5_ton < 2.0 * chartInstance->c5_delt) {
        transitionList[numTransitions] = 0;
        numTransitions++;
      }
      sf_debug_transition_conflict_check_end();
      if(numTransitions>1) {
        _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
      }
    }
    _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,17);
    _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,2);
    chartInstance->c5_tp_Fire_region_1 = 0U;
    chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_NO_ACTIVE_CHILD;
    _SFD_CS_CALL(STATE_INACTIVE_TAG,2);
    _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,2);
    chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_Coast_region_1;
    _SFD_CS_CALL(STATE_ACTIVE_TAG,3);
    chartInstance->c5_tp_Coast_region_1 = 1U;
    *c5_jets = 0.0;
    _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
    *c5_ton = 0.0;
    _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
    *c5_enable = 0.0;
    _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
  } else {
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,0);
    if(CV_TRANSITION_EVAL(0U, (int32_T)_SFD_CCP_CALL(0,0,((*c5_ton < 2.0 *
         chartInstance->c5_delt)!=0))) != 0U != 0) {
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,0);
      *c5_enable = 1.0;
      _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,3);
      if(CV_TRANSITION_EVAL(3U, (int32_T)_SFD_CCP_CALL(3,0,((*c5_ton >
           chartInstance->c5_tmin)!=0))) != 0U != 0) {
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,3);
        chartInstance->c5_count = 2.0;
        _SFD_DATA_RANGE_CHECK(chartInstance->c5_count, 7U);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,2);
        chartInstance->c5_tp_Fire_region_1 = 0U;
        chartInstance->c5_is_c5_LMdap_Library_NCS =
          (uint8_T)c5_IN_NO_ACTIVE_CHILD;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,2);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,2);
        chartInstance->c5_is_c5_LMdap_Library_NCS =
          (uint8_T)c5_IN_Skip_a_Sample_1;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,7);
        chartInstance->c5_tp_Skip_a_Sample_1 = 1U;
        chartInstance->c5_count = chartInstance->c5_count - 1.0;
        _SFD_DATA_RANGE_CHECK(chartInstance->c5_count, 7U);
      } else {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,21);
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,21);
        *c5_enable = 0.0;
        _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,2);
        chartInstance->c5_tp_Fire_region_1 = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,2);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,2);
        chartInstance->c5_is_c5_LMdap_Library_NCS =
          (uint8_T)c5_IN_Coast_region_1;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,3);
        chartInstance->c5_tp_Coast_region_1 = 1U;
        *c5_jets = 0.0;
        _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
        *c5_ton = 0.0;
        _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
        *c5_enable = 0.0;
        _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
      }
    } else {
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,4);
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,4);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,2);
      chartInstance->c5_tp_Fire_region_1 = 0U;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,2);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,2);
      chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_Fire_region_1;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,2);
      chartInstance->c5_tp_Fire_region_1 = 1U;
      *c5_jets = -(*c5_Nofjets);
      _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
      *c5_ton = *c5_tjcalc + *c5_tjcalc1;
      _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
    }
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,2);
}

static void c5_Coast_region_2(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
  real_T *c5_Firefct1;
  real_T *c5_Nofjets;
  real_T *c5_jets;
  real_T *c5_tjcalc;
  real_T *c5_tjcalc1;
  real_T *c5_ton;
  real_T (*c5_e)[2];
  c5_jets = (real_T *)ssGetOutputPortSignal(chartInstance->S, 1);
  c5_tjcalc = (real_T *)ssGetInputPortSignal(chartInstance->S, 7);
  c5_tjcalc1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 6);
  c5_Nofjets = (real_T *)ssGetInputPortSignal(chartInstance->S, 0);
  c5_ton = (real_T *)ssGetOutputPortSignal(chartInstance->S, 3);
  c5_Firefct1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 2);
  c5_e = (real_T (*)[2])ssGetInputPortSignal(chartInstance->S, 1);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,0);
  _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,5);
  if(CV_TRANSITION_EVAL(5U, (_SFD_CCP_CALL(5,0,(((*c5_e)[1] > 0.0)!=0)) != 0) &&
    (_SFD_CCP_CALL(5,1,((*c5_Firefct1 > 0.0)!=0)) != 0))
   != 0U != 0) {
    _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,5);
    _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,0);
    chartInstance->c5_tp_Coast_region_2 = 0U;
    _SFD_CS_CALL(STATE_INACTIVE_TAG,0);
    _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,0);
    chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_Fire_region_1;
    _SFD_CS_CALL(STATE_ACTIVE_TAG,2);
    chartInstance->c5_tp_Fire_region_1 = 1U;
    *c5_jets = -(*c5_Nofjets);
    _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
    *c5_ton = *c5_tjcalc + *c5_tjcalc1;
    _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,0);
}

static void c5_Coast_region_1(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
  real_T *c5_Firefct2;
  real_T *c5_Nofjets;
  real_T *c5_jets;
  real_T *c5_tjcalc;
  real_T *c5_tjcalc1;
  real_T *c5_ton;
  real_T (*c5_e)[2];
  c5_jets = (real_T *)ssGetOutputPortSignal(chartInstance->S, 1);
  c5_tjcalc = (real_T *)ssGetInputPortSignal(chartInstance->S, 7);
  c5_tjcalc1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 6);
  c5_Nofjets = (real_T *)ssGetInputPortSignal(chartInstance->S, 0);
  c5_ton = (real_T *)ssGetOutputPortSignal(chartInstance->S, 3);
  c5_Firefct2 = (real_T *)ssGetInputPortSignal(chartInstance->S, 4);
  c5_e = (real_T (*)[2])ssGetInputPortSignal(chartInstance->S, 1);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,3);
  _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,22);
  if(CV_TRANSITION_EVAL(22U, (_SFD_CCP_CALL(22,0,(((*c5_e)[1] < 0.0)!=0)) != 0)
    && (_SFD_CCP_CALL(22,1,((*c5_Firefct2 < 0.0)!=0)) != 0
     )) != 0U != 0) {
    _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,22);
    _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,3);
    chartInstance->c5_tp_Coast_region_1 = 0U;
    _SFD_CS_CALL(STATE_INACTIVE_TAG,3);
    _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,3);
    chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_Fire_region_2;
    _SFD_CS_CALL(STATE_ACTIVE_TAG,4);
    chartInstance->c5_tp_Fire_region_2 = 1U;
    *c5_jets = *c5_Nofjets;
    _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
    *c5_ton = *c5_tjcalc - *c5_tjcalc1;
    _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,3);
}

static void c5_Fire_region_2(SFc5_LMdap_Library_NCSInstanceStruct *chartInstance)
{
  real_T *c5_ton;
  real_T *c5_Coastfct2;
  real_T *c5_enable;
  real_T *c5_Nofjets;
  real_T *c5_jets;
  real_T *c5_tjcalc;
  real_T *c5_tjcalc1;
  real_T (*c5_e)[2];
  c5_jets = (real_T *)ssGetOutputPortSignal(chartInstance->S, 1);
  c5_tjcalc = (real_T *)ssGetInputPortSignal(chartInstance->S, 7);
  c5_tjcalc1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 6);
  c5_enable = (real_T *)ssGetOutputPortSignal(chartInstance->S, 2);
  c5_Coastfct2 = (real_T *)ssGetInputPortSignal(chartInstance->S, 5);
  c5_Nofjets = (real_T *)ssGetInputPortSignal(chartInstance->S, 0);
  c5_ton = (real_T *)ssGetOutputPortSignal(chartInstance->S, 3);
  c5_e = (real_T (*)[2])ssGetInputPortSignal(chartInstance->S, 1);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,4);
  _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,13);
  if(CV_TRANSITION_EVAL(13U, (int32_T)_SFD_CCP_CALL(13,0,((*c5_ton < 2.0 *
       chartInstance->c5_delt)!=0))) != 0U != 0) {
    if(sf_debug_transition_conflict_check_enabled()) {
      unsigned int transitionList[2];
      unsigned int numTransitions=1;
      transitionList[0] = 13;
      sf_debug_transition_conflict_check_begin();
      if(((*c5_e)[1] > 0.0) && (*c5_Coastfct2 > 0.0)) {
        transitionList[numTransitions] = 9;
        numTransitions++;
      }
      sf_debug_transition_conflict_check_end();
      if(numTransitions>1) {
        _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
      }
    }
    _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,13);
    *c5_enable = 1.0;
    _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,6);
    if(CV_TRANSITION_EVAL(6U, (int32_T)_SFD_CCP_CALL(6,0,((*c5_ton >
         chartInstance->c5_tmin)!=0))) != 0U != 0) {
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,6);
      chartInstance->c5_count = 2.0;
      _SFD_DATA_RANGE_CHECK(chartInstance->c5_count, 7U);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,4);
      chartInstance->c5_tp_Fire_region_2 = 0U;
      chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_NO_ACTIVE_CHILD;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,4);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,4);
      chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_Skip_a_Sample_2;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,1);
      chartInstance->c5_tp_Skip_a_Sample_2 = 1U;
      chartInstance->c5_count = chartInstance->c5_count - 1.0;
      _SFD_DATA_RANGE_CHECK(chartInstance->c5_count, 7U);
    } else {
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,2);
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,2);
      *c5_enable = 0.0;
      _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,4);
      chartInstance->c5_tp_Fire_region_2 = 0U;
      chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_NO_ACTIVE_CHILD;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,4);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,4);
      chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_Coast_region_2;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,0);
      chartInstance->c5_tp_Coast_region_2 = 1U;
      *c5_jets = 0.0;
      _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
      *c5_ton = 0.0;
      _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
      *c5_enable = 0.0;
      _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
    }
  } else {
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,9);
    if(CV_TRANSITION_EVAL(9U, (_SFD_CCP_CALL(9,0,(((*c5_e)[1] > 0.0)!=0)) != 0)
      && (_SFD_CCP_CALL(9,1,((*c5_Coastfct2 > 0.0)!=0)) != 0))
     != 0U != 0) {
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,9);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,4);
      chartInstance->c5_tp_Fire_region_2 = 0U;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,4);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,4);
      chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_Coast_region_2;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,0);
      chartInstance->c5_tp_Coast_region_2 = 1U;
      *c5_jets = 0.0;
      _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
      *c5_ton = 0.0;
      _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
      *c5_enable = 0.0;
      _SFD_DATA_RANGE_CHECK(*c5_enable, 9U);
    } else {
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,14);
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,14);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,4);
      chartInstance->c5_tp_Fire_region_2 = 0U;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,4);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,4);
      chartInstance->c5_is_c5_LMdap_Library_NCS = (uint8_T)c5_IN_Fire_region_2;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,4);
      chartInstance->c5_tp_Fire_region_2 = 1U;
      *c5_jets = *c5_Nofjets;
      _SFD_DATA_RANGE_CHECK(*c5_jets, 0U);
      *c5_ton = *c5_tjcalc - *c5_tjcalc1;
      _SFD_DATA_RANGE_CHECK(*c5_ton, 3U);
    }
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,4);
}

static void init_script_number_translation(uint32_T c5_machineNumber, uint32_T
 c5_chartNumber)
{
}

const mxArray *sf_c5_LMdap_Library_NCS_get_eml_resolved_functions_info(void)
{
  const mxArray *c5_nameCaptureInfo = NULL;
  c5_nameCaptureInfo = NULL;
  sf_mex_assign(&c5_nameCaptureInfo, sf_mex_create(NULL, "nameCaptureInfo", 0,
    0U, 1U, 2, 0, 1));
  return c5_nameCaptureInfo;
}

static void init_test_point_addr_map(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
  chartInstance->c5_testPointAddrMap[0] = &chartInstance->c5_count;
  chartInstance->c5_testPointAddrMap[1] = &chartInstance->c5_tp_Coast_region_1;
  chartInstance->c5_testPointAddrMap[2] = &chartInstance->c5_tp_Coast_region_2;
  chartInstance->c5_testPointAddrMap[3] = &chartInstance->c5_tp_Fire_region_1;
  chartInstance->c5_testPointAddrMap[4] = &chartInstance->c5_tp_Fire_region_2;
  chartInstance->c5_testPointAddrMap[5] = &chartInstance->c5_tp_Skip_a_Sample_1;
  chartInstance->c5_testPointAddrMap[6] = &chartInstance->c5_tp_Skip_a_Sample_2;
  chartInstance->c5_testPointAddrMap[7] = &chartInstance->c5_tp_Start;
  chartInstance->c5_testPointAddrMap[8] =
    &chartInstance->c5_tp_Wait_for_stable_rate;
}

static void **get_test_point_address_map(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
  return &chartInstance->c5_testPointAddrMap[0];
}

static rtwCAPI_ModelMappingInfo
*get_test_point_mapping_info(SFc5_LMdap_Library_NCSInstanceStruct *chartInstance)
{
  return &chartInstance->c5_testPointMappingInfo;
}

static void init_dsm_address_info(SFc5_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
}

/* SFunction Glue Code */
static void init_test_point_mapping_info(SimStruct *S);
void sf_c5_LMdap_Library_NCS_get_check_sum(mxArray *plhs[])
{
  ((real_T *)mxGetPr((plhs[0])))[0] = (real_T)(1812582305U);
  ((real_T *)mxGetPr((plhs[0])))[1] = (real_T)(3669507377U);
  ((real_T *)mxGetPr((plhs[0])))[2] = (real_T)(3681109533U);
  ((real_T *)mxGetPr((plhs[0])))[3] = (real_T)(529047913U);
}

mxArray *sf_c5_LMdap_Library_NCS_get_autoinheritance_info(void)
{
  const char *autoinheritanceFields[] =
  {"checksum","inputs","parameters","outputs"};
  mxArray *mxAutoinheritanceInfo =
  mxCreateStructMatrix(1,1,4,autoinheritanceFields);
  {
    mxArray *mxChecksum = mxCreateDoubleMatrix(4,1,mxREAL);
    double *pr = mxGetPr(mxChecksum);
    pr[0] = (double)(1325420091U);
    pr[1] = (double)(1016604680U);
    pr[2] = (double)(3208558491U);
    pr[3] = (double)(3002036755U);
    mxSetField(mxAutoinheritanceInfo,0,"checksum",mxChecksum);
  }
  {
    const char *dataFields[] = {"size","type","complexity"};
    mxArray *mxData = mxCreateStructMatrix(1,8,3,dataFields);
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,0,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,0,"type",mxType);
    }
    mxSetField(mxData,0,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(2);
      pr[1] = (double)(1);
      mxSetField(mxData,1,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,1,"type",mxType);
    }
    mxSetField(mxData,1,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,2,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,2,"type",mxType);
    }
    mxSetField(mxData,2,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,3,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,3,"type",mxType);
    }
    mxSetField(mxData,3,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,4,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,4,"type",mxType);
    }
    mxSetField(mxData,4,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,5,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,5,"type",mxType);
    }
    mxSetField(mxData,5,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,6,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,6,"type",mxType);
    }
    mxSetField(mxData,6,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,7,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,7,"type",mxType);
    }
    mxSetField(mxData,7,"complexity",mxCreateDoubleScalar(0));
    mxSetField(mxAutoinheritanceInfo,0,"inputs",mxData);
  }
  {
    const char *dataFields[] = {"size","type","complexity"};
    mxArray *mxData = mxCreateStructMatrix(1,2,3,dataFields);
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,0,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,0,"type",mxType);
    }
    mxSetField(mxData,0,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,1,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,1,"type",mxType);
    }
    mxSetField(mxData,1,"complexity",mxCreateDoubleScalar(0));
    mxSetField(mxAutoinheritanceInfo,0,"parameters",mxData);
  }
  {
    const char *dataFields[] = {"size","type","complexity"};
    mxArray *mxData = mxCreateStructMatrix(1,3,3,dataFields);
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,0,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,0,"type",mxType);
    }
    mxSetField(mxData,0,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,1,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,1,"type",mxType);
    }
    mxSetField(mxData,1,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,2,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,2,"type",mxType);
    }
    mxSetField(mxData,2,"complexity",mxCreateDoubleScalar(0));
    mxSetField(mxAutoinheritanceInfo,0,"outputs",mxData);
  }
  return(mxAutoinheritanceInfo);
}

static void chart_debug_initialization(SimStruct *S, unsigned int
 fullDebuggerInitialization)
{
  SFc5_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc5_LMdap_Library_NCSInstanceStruct *) ((ChartInfoStruct
    *)(ssGetUserData(S)))->chartInstance;
  if(ssIsFirstInitCond(S) && fullDebuggerInitialization==1) {
    /* do this only if simulation is starting */
    if(!sim_mode_is_rtw_gen(S)) {
      {
        unsigned int chartAlreadyPresent;
        chartAlreadyPresent =
          sf_debug_initialize_chart(_LMdap_Library_NCSMachineNumber_,
         5,
         8,
         23,
         14,
         0,
         0,
         0,
         0,
         0,
         &(chartInstance->chartNumber),
         &(chartInstance->instanceNumber),
         ssGetPath(S),
         (void *)S);
        if(chartAlreadyPresent==0) {
          /* this is the first instance */
          init_script_number_translation(_LMdap_Library_NCSMachineNumber_,chartInstance->chartNumber);
          sf_debug_set_chart_disable_implicit_casting(_LMdap_Library_NCSMachineNumber_,chartInstance->chartNumber,0);
          sf_debug_set_chart_event_thresholds(_LMdap_Library_NCSMachineNumber_,
           chartInstance->chartNumber,
           0,
           0,
           0);

          _SFD_SET_DATA_PROPS(8,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Nofjets",0,NULL);
          _SFD_SET_DATA_PROPS(0,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"jets",0,NULL);
          {
            unsigned int dimVector[1];
            dimVector[0]= 2;
            _SFD_SET_DATA_PROPS(6,1,1,0,SF_DOUBLE,1,&(dimVector[0]),0,0,0,0.0,1.0,0,"e",0,NULL);
          }
          _SFD_SET_DATA_PROPS(9,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"enable",0,NULL);
          _SFD_SET_DATA_PROPS(3,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"ton",0,NULL);
          _SFD_SET_DATA_PROPS(11,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Firefct1",0,NULL);
          _SFD_SET_DATA_PROPS(12,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Coastfct1",0,NULL);
          _SFD_SET_DATA_PROPS(1,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Firefct2",0,NULL);
          _SFD_SET_DATA_PROPS(2,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Coastfct2",0,NULL);
          _SFD_SET_DATA_PROPS(4,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"tjcalc1",0,NULL);
          _SFD_SET_DATA_PROPS(13,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"tjcalc",0,NULL);
          _SFD_SET_DATA_PROPS(10,10,0,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"tmin",0,NULL);
          _SFD_SET_DATA_PROPS(5,10,0,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"delt",0,NULL);
          _SFD_SET_DATA_PROPS(7,0,0,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"count",0,NULL);
          _SFD_STATE_INFO(3,0,0);
          _SFD_STATE_INFO(0,0,0);
          _SFD_STATE_INFO(2,0,0);
          _SFD_STATE_INFO(4,0,0);
          _SFD_STATE_INFO(7,0,0);
          _SFD_STATE_INFO(1,0,0);
          _SFD_STATE_INFO(5,0,0);
          _SFD_STATE_INFO(6,0,0);
          _SFD_CH_SUBSTATE_COUNT(8);
          _SFD_CH_SUBSTATE_DECOMP(0);
          _SFD_CH_SUBSTATE_INDEX(0,3);
          _SFD_CH_SUBSTATE_INDEX(1,0);
          _SFD_CH_SUBSTATE_INDEX(2,2);
          _SFD_CH_SUBSTATE_INDEX(3,4);
          _SFD_CH_SUBSTATE_INDEX(4,7);
          _SFD_CH_SUBSTATE_INDEX(5,1);
          _SFD_CH_SUBSTATE_INDEX(6,5);
          _SFD_CH_SUBSTATE_INDEX(7,6);
          _SFD_ST_SUBSTATE_COUNT(3,0);
          _SFD_ST_SUBSTATE_COUNT(0,0);
          _SFD_ST_SUBSTATE_COUNT(2,0);
          _SFD_ST_SUBSTATE_COUNT(4,0);
          _SFD_ST_SUBSTATE_COUNT(7,0);
          _SFD_ST_SUBSTATE_COUNT(1,0);
          _SFD_ST_SUBSTATE_COUNT(5,0);
          _SFD_ST_SUBSTATE_COUNT(6,0);
        }
        _SFD_CV_INIT_CHART(8,1,0,0);
        {
          _SFD_CV_INIT_STATE(3,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(0,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(2,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(4,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(7,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(1,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(5,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(6,0,0,0,0,0,NULL,NULL);
        }

        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {9};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(10,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        _SFD_CV_INIT_TRANS(11,0,NULL,NULL,0,NULL);

        _SFD_CV_INIT_TRANS(20,0,NULL,NULL,0,NULL);

        {
          static unsigned int sStartGuardMap[] = {3,12,27,36};
          static unsigned int sEndGuardMap[] = {9,22,33,47};
          static int sPostFixPredicateTree[] = {0,1,-3,2,3,-3,-2};
          _SFD_CV_INIT_TRANS(1,4,&(sStartGuardMap[0]),&(sEndGuardMap[0]),7,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {3,12,27};
          static unsigned int sEndGuardMap[] = {9,24,37};
          static int sPostFixPredicateTree[] = {0,1,-3,2,-3};
          _SFD_CV_INIT_TRANS(16,3,&(sStartGuardMap[0]),&(sEndGuardMap[0]),5,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {3,12,27};
          static unsigned int sEndGuardMap[] = {9,24,37};
          static int sPostFixPredicateTree[] = {0,1,-3,2,-3};
          _SFD_CV_INIT_TRANS(18,3,&(sStartGuardMap[0]),&(sEndGuardMap[0]),5,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {3,12,27,36};
          static unsigned int sEndGuardMap[] = {9,22,33,47};
          static int sPostFixPredicateTree[] = {0,1,-3,2,3,-3,-2};
          _SFD_CV_INIT_TRANS(19,4,&(sStartGuardMap[0]),&(sEndGuardMap[0]),7,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {1,10};
          static unsigned int sEndGuardMap[] = {7,20};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(5,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {9};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(7,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        _SFD_CV_INIT_TRANS(4,0,NULL,NULL,0,NULL);

        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {11};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(0,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {1,10};
          static unsigned int sEndGuardMap[] = {7,22};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(17,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        _SFD_CV_INIT_TRANS(2,0,NULL,NULL,0,NULL);

        {
          static unsigned int sStartGuardMap[] = {1,10};
          static unsigned int sEndGuardMap[] = {7,21};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(9,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        _SFD_CV_INIT_TRANS(21,0,NULL,NULL,0,NULL);

        _SFD_CV_INIT_TRANS(12,0,NULL,NULL,0,NULL);

        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {9};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(3,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {9};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(6,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        _SFD_CV_INIT_TRANS(15,0,NULL,NULL,0,NULL);

        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {9};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(8,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {11};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(13,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {1,10};
          static unsigned int sEndGuardMap[] = {7,20};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(22,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        _SFD_CV_INIT_TRANS(14,0,NULL,NULL,0,NULL);

        _SFD_TRANS_COV_WTS(10,0,1,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {9};
          _SFD_TRANS_COV_MAPS(10,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(11,0,0,0,1);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(11,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(20,0,0,0,1);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(20,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(1,0,4,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {3,12,27,36};
          static unsigned int sEndGuardMap[] = {9,22,33,47};
          _SFD_TRANS_COV_MAPS(1,
           0,NULL,NULL,
           4,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(16,0,3,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {3,12,27};
          static unsigned int sEndGuardMap[] = {9,24,37};
          _SFD_TRANS_COV_MAPS(16,
           0,NULL,NULL,
           3,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(18,0,3,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {3,12,27};
          static unsigned int sEndGuardMap[] = {9,24,37};
          _SFD_TRANS_COV_MAPS(18,
           0,NULL,NULL,
           3,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(19,0,4,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {3,12,27,36};
          static unsigned int sEndGuardMap[] = {9,22,33,47};
          _SFD_TRANS_COV_MAPS(19,
           0,NULL,NULL,
           4,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(5,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1,10};
          static unsigned int sEndGuardMap[] = {7,20};
          _SFD_TRANS_COV_MAPS(5,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(7,0,1,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {9};
          _SFD_TRANS_COV_MAPS(7,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(4,0,0,0,0);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(4,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(0,0,1,1,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {11};
          _SFD_TRANS_COV_MAPS(0,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           1,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(17,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1,10};
          static unsigned int sEndGuardMap[] = {7,22};
          _SFD_TRANS_COV_MAPS(17,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(2,0,0,1,0);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(2,
           0,NULL,NULL,
           0,NULL,NULL,
           1,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(9,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1,10};
          static unsigned int sEndGuardMap[] = {7,21};
          _SFD_TRANS_COV_MAPS(9,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(21,0,0,1,0);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(21,
           0,NULL,NULL,
           0,NULL,NULL,
           1,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(12,0,0,0,1);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(12,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(3,0,1,1,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {9};
          _SFD_TRANS_COV_MAPS(3,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           1,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(6,0,1,1,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {9};
          _SFD_TRANS_COV_MAPS(6,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           1,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(15,0,0,0,1);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(15,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(8,0,1,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {9};
          _SFD_TRANS_COV_MAPS(8,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(13,0,1,1,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {11};
          _SFD_TRANS_COV_MAPS(13,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           1,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(22,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1,10};
          static unsigned int sEndGuardMap[] = {7,20};
          _SFD_TRANS_COV_MAPS(22,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(14,0,0,0,0);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(14,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL);
        }

        {
          real_T *c5_Nofjets;
          real_T *c5_jets;
          real_T (*c5_e)[2];
          real_T *c5_enable;
          real_T *c5_ton;
          real_T *c5_Firefct1;
          real_T *c5_Coastfct1;
          real_T *c5_Firefct2;
          real_T *c5_Coastfct2;
          real_T *c5_tjcalc1;
          real_T *c5_tjcalc;
          c5_jets = (real_T *)ssGetOutputPortSignal(chartInstance->S, 1);
          c5_tjcalc = (real_T *)ssGetInputPortSignal(chartInstance->S, 7);
          c5_Coastfct1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 3);
          c5_tjcalc1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 6);
          c5_enable = (real_T *)ssGetOutputPortSignal(chartInstance->S, 2);
          c5_Coastfct2 = (real_T *)ssGetInputPortSignal(chartInstance->S, 5);
          c5_Nofjets = (real_T *)ssGetInputPortSignal(chartInstance->S, 0);
          c5_ton = (real_T *)ssGetOutputPortSignal(chartInstance->S, 3);
          c5_Firefct2 = (real_T *)ssGetInputPortSignal(chartInstance->S, 4);
          c5_Firefct1 = (real_T *)ssGetInputPortSignal(chartInstance->S, 2);
          c5_e = (real_T (*)[2])ssGetInputPortSignal(chartInstance->S, 1);
          _SFD_SET_DATA_VALUE_PTR(8U, c5_Nofjets);
          _SFD_SET_DATA_VALUE_PTR(0U, c5_jets);
          _SFD_SET_DATA_VALUE_PTR(6U, c5_e);
          _SFD_SET_DATA_VALUE_PTR(9U, c5_enable);
          _SFD_SET_DATA_VALUE_PTR(3U, c5_ton);
          _SFD_SET_DATA_VALUE_PTR(11U, c5_Firefct1);
          _SFD_SET_DATA_VALUE_PTR(12U, c5_Coastfct1);
          _SFD_SET_DATA_VALUE_PTR(1U, c5_Firefct2);
          _SFD_SET_DATA_VALUE_PTR(2U, c5_Coastfct2);
          _SFD_SET_DATA_VALUE_PTR(4U, c5_tjcalc1);
          _SFD_SET_DATA_VALUE_PTR(13U, c5_tjcalc);
          _SFD_SET_DATA_VALUE_PTR(10U, &chartInstance->c5_tmin);
          _SFD_SET_DATA_VALUE_PTR(5U, &chartInstance->c5_delt);
          _SFD_SET_DATA_VALUE_PTR(7U, &chartInstance->c5_count);
        }
      }
    }
  } else {
    sf_debug_reset_current_state_configuration(_LMdap_Library_NCSMachineNumber_,chartInstance->chartNumber,chartInstance->instanceNumber);
  }
}

static void sf_opaque_initialize_c5_LMdap_Library_NCS(void *chartInstanceVar)
{
  chart_debug_initialization(((SFc5_LMdap_Library_NCSInstanceStruct*)
    chartInstanceVar)->S,0);
  initialize_params_c5_LMdap_Library_NCS((SFc5_LMdap_Library_NCSInstanceStruct*)
   chartInstanceVar);
  initialize_c5_LMdap_Library_NCS((SFc5_LMdap_Library_NCSInstanceStruct*)
   chartInstanceVar);
}

static void sf_opaque_enable_c5_LMdap_Library_NCS(void *chartInstanceVar)
{
  enable_c5_LMdap_Library_NCS((SFc5_LMdap_Library_NCSInstanceStruct*)
   chartInstanceVar);
}

static void sf_opaque_disable_c5_LMdap_Library_NCS(void *chartInstanceVar)
{
  disable_c5_LMdap_Library_NCS((SFc5_LMdap_Library_NCSInstanceStruct*)
   chartInstanceVar);
}

static void sf_opaque_gateway_c5_LMdap_Library_NCS(void *chartInstanceVar)
{
  sf_c5_LMdap_Library_NCS((SFc5_LMdap_Library_NCSInstanceStruct*)
   chartInstanceVar);
}

static void sf_opaque_terminate_c5_LMdap_Library_NCS(void *chartInstanceVar)
{
  if(chartInstanceVar!=NULL) {
    SimStruct *S = ((SFc5_LMdap_Library_NCSInstanceStruct*) chartInstanceVar)->S;
    if (sim_mode_is_rtw_gen(S) || sim_mode_is_external(S)) {
      sf_clear_rtw_identifier(S);
    }
    finalize_c5_LMdap_Library_NCS((SFc5_LMdap_Library_NCSInstanceStruct*)
     chartInstanceVar);
    if(!sim_mode_is_rtw_gen(S)) {
      ssSetModelMappingInfoPtr(S, NULL);
    }
    free((void *)chartInstanceVar);
    ssSetUserData(S,NULL);
  }
}

extern unsigned int sf_machine_global_initializer_called(void);
static void mdlProcessParameters_c5_LMdap_Library_NCS(SimStruct *S)
{
  int i;
  for(i=0;i<ssGetNumRunTimeParams(S);i++) {
    if(ssGetSFcnParamTunable(S,i)) {
      ssUpdateDlgParamAsRunTimeParam(S,i);
    }
  }
  if(sf_machine_global_initializer_called()) {
    initialize_params_c5_LMdap_Library_NCS((SFc5_LMdap_Library_NCSInstanceStruct*)(((ChartInfoStruct
        *)ssGetUserData(S))->chartInstance));
  }
}

static void mdlSetWorkWidths_c5_LMdap_Library_NCS(SimStruct *S)
{
  /* Actual parameters from chart:
     delt tmin 
   */
  const char_T *rtParamNames[] = {"p1","p2"};

  ssSetNumRunTimeParams(S,ssGetSFcnParamsCount(S));
  /* registration for delt*/
  ssRegDlgParamAsRunTimeParam(S, 0, 0, rtParamNames[0], SS_DOUBLE);
  /* registration for tmin*/
  ssRegDlgParamAsRunTimeParam(S, 1, 1, rtParamNames[1], SS_DOUBLE);

  if(sim_mode_is_rtw_gen(S) || sim_mode_is_external(S)) {
    int_T chartIsInlinable =
      (int_T)sf_is_chart_inlinable("LMdap_Library_NCS",5);
    ssSetStateflowIsInlinable(S,chartIsInlinable);
    ssSetEnableFcnIsTrivial(S,1);
    ssSetDisableFcnIsTrivial(S,1);
    ssSetNotMultipleInlinable(S,sf_rtw_info_uint_prop("LMdap_Library_NCS",5,"gatewayCannotBeInlinedMultipleTimes"));
    if(chartIsInlinable) {
      ssSetInputPortOptimOpts(S, 0, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 1, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 2, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 3, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 4, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 5, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 6, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 7, SS_REUSABLE_AND_LOCAL);
      sf_mark_chart_expressionable_inputs(S,"LMdap_Library_NCS",5,8);
      sf_mark_chart_reusable_outputs(S,"LMdap_Library_NCS",5,3);
    }
    sf_set_rtw_dwork_info(S,"LMdap_Library_NCS",5);
    ssSetHasSubFunctions(S,!(chartIsInlinable));
    ssSetOptions(S,ssGetOptions(S)|SS_OPTION_WORKS_WITH_CODE_REUSE);
  }

  ssSetChecksum0(S,(571209513U));
  ssSetChecksum1(S,(285580725U));
  ssSetChecksum2(S,(2118218585U));
  ssSetChecksum3(S,(3665865585U));

  ssSetmdlDerivatives(S, NULL);

  ssSetExplicitFCSSCtrl(S,1);
}

static void mdlRTW_c5_LMdap_Library_NCS(SimStruct *S)
{
  if(sim_mode_is_rtw_gen(S)) {
    sf_write_symbol_mapping(S, "LMdap_Library_NCS", 5);
    ssWriteRTWStrParam(S, "StateflowChartType", "Stateflow");
  }
}

static void mdlStart_c5_LMdap_Library_NCS(SimStruct *S)
{
  SFc5_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc5_LMdap_Library_NCSInstanceStruct
    *)malloc(sizeof(SFc5_LMdap_Library_NCSInstanceStruct));
  if(chartInstance==NULL) {
    sf_mex_error_message("Could not allocate memory for chart instance.");
  }
  chartInstance->chartInfo.chartInstance = chartInstance;
  chartInstance->chartInfo.isEMLChart = 0;
  chartInstance->chartInfo.chartInitialized = 0;
  chartInstance->chartInfo.sFunctionGateway =
    sf_opaque_gateway_c5_LMdap_Library_NCS;
  chartInstance->chartInfo.initializeChart =
    sf_opaque_initialize_c5_LMdap_Library_NCS;
  chartInstance->chartInfo.terminateChart =
    sf_opaque_terminate_c5_LMdap_Library_NCS;
  chartInstance->chartInfo.enableChart = sf_opaque_enable_c5_LMdap_Library_NCS;
  chartInstance->chartInfo.disableChart = sf_opaque_disable_c5_LMdap_Library_NCS;
  chartInstance->chartInfo.zeroCrossings = NULL;
  chartInstance->chartInfo.outputs = NULL;
  chartInstance->chartInfo.derivatives = NULL;
  chartInstance->chartInfo.mdlRTW = mdlRTW_c5_LMdap_Library_NCS;
  chartInstance->chartInfo.mdlStart = mdlStart_c5_LMdap_Library_NCS;
  chartInstance->chartInfo.mdlSetWorkWidths =
    mdlSetWorkWidths_c5_LMdap_Library_NCS;
  chartInstance->chartInfo.extModeExec = NULL;
  chartInstance->chartInfo.restoreLastMajorStepConfiguration = NULL;
  chartInstance->chartInfo.restoreBeforeLastMajorStepConfiguration = NULL;
  chartInstance->chartInfo.storeCurrentConfiguration = NULL;
  chartInstance->S = S;
  ssSetUserData(S,(void *)(&(chartInstance->chartInfo))); /* register the chart instance with simstruct */

  if(!sim_mode_is_rtw_gen(S)) {
    init_test_point_mapping_info(S);
    init_dsm_address_info(chartInstance);
  }
  chart_debug_initialization(S,1);
}

void c5_LMdap_Library_NCS_method_dispatcher(SimStruct *S, int_T method, void
 *data)
{
  switch (method) {
   case SS_CALL_MDL_START:
    mdlStart_c5_LMdap_Library_NCS(S);
    break;
   case SS_CALL_MDL_SET_WORK_WIDTHS:
    mdlSetWorkWidths_c5_LMdap_Library_NCS(S);
    break;
   case SS_CALL_MDL_PROCESS_PARAMETERS:
    mdlProcessParameters_c5_LMdap_Library_NCS(S);
    break;
   default:
    /* Unhandled method */
    sf_mex_error_message("Stateflow Internal Error:\n"
     "Error calling c5_LMdap_Library_NCS_method_dispatcher.\n"
     "Can't handle method %d.\n", method);
    break;
  }
}

static const rtwCAPI_DataTypeMap dataTypeMap[] = {
  /* cName, mwName, numElements, elemMapIndex, dataSize, slDataId, isComplex, isPointer */
  {"real_T", "real_T", 0, 0, sizeof(real_T), SS_DOUBLE, 0, 0},
  {"uint8_T", "uint8_T", 0, 0, sizeof(uint8_T), SS_UINT8, 0, 0}};

static const rtwCAPI_FixPtMap fixedPointMap[] = {
  /* *fracSlope, *bias, scaleType, wordLength, exponent, isSigned */
  {NULL, NULL, rtwCAPI_FIX_RESERVED, 64, 0, 0}};

static const rtwCAPI_DimensionMap dimensionMap[] = {
  /* dataOrientation, dimArrayIndex, numDims*/
  {rtwCAPI_SCALAR, 0, 2}};

static const uint_T dimensionArray[] = {
  1, 1};

static real_T sfCAPIsampleTimeZero = 0.0;
static const rtwCAPI_SampleTimeMap sampleTimeMap[] = {
  /* *period, *offset, taskId, mode */
  {&sfCAPIsampleTimeZero, &sfCAPIsampleTimeZero, 0, 0}
};

static const rtwCAPI_Signals testPointSignals[] = {
  /* addrMapIndex, sysNum, SFRelativePath, dataName, portNumber, dataTypeIndex, dimIndex, fixPtIdx, sTimeIndex */
  {0, 0,"StateflowChart/count", "count", 0, 0, 0, 0, 0},
  {1, 0, "StateflowChart/Coast_region_1", "Coast_region_1", 0, 1, 0, 0, 0},
  {2, 0, "StateflowChart/Coast_region_2", "Coast_region_2", 0, 1, 0, 0, 0},
  {3, 0, "StateflowChart/Fire_region_1", "Fire_region_1", 0, 1, 0, 0, 0},
  {4, 0, "StateflowChart/Fire_region_2", "Fire_region_2", 0, 1, 0, 0, 0},
  {5, 0, "StateflowChart/Skip_a_Sample_1", "Skip_a_Sample_1", 0, 1, 0, 0, 0},
  {6, 0, "StateflowChart/Skip_a_Sample_2", "Skip_a_Sample_2", 0, 1, 0, 0, 0},
  {7, 0, "StateflowChart/Start", "Start", 0, 1, 0, 0, 0},
  {8, 0, "StateflowChart/Wait_for_stable_rate", "Wait_for_stable_rate", 0, 1, 0,
    0, 0}};

static rtwCAPI_ModelMappingStaticInfo testPointMappingStaticInfo = {
  /* block signal monitoring */
  {
    testPointSignals,                   /* Block signals Array  */
    9                                   /* Num Block IO signals */
  },

  /* parameter tuning */
  {
    NULL,                               /* Block parameters Array    */
    0,                                  /* Num block parameters      */
    NULL,                               /* Variable parameters Array */
    0                                   /* Num variable parameters   */
  },

  /* block states */
  {
    NULL,                               /* Block States array        */
    0                                   /* Num Block States          */
  },

  /* Static maps */
  {
    dataTypeMap,                        /* Data Type Map            */
    dimensionMap,                       /* Data Dimension Map       */
    fixedPointMap,                      /* Fixed Point Map          */
    NULL,                               /* Structure Element map    */
    sampleTimeMap,                      /* Sample Times Map         */
    dimensionArray                      /* Dimension Array          */
  },

  /* Target type */
  "float"
};

static void init_test_point_mapping_info(SimStruct *S) {
  rtwCAPI_ModelMappingInfo *testPointMappingInfo;
  void **testPointAddrMap;
  SFc5_LMdap_Library_NCSInstanceStruct *chartInstance;

  chartInstance = (SFc5_LMdap_Library_NCSInstanceStruct *) ((ChartInfoStruct
    *)(ssGetUserData(S)))->chartInstance;
  init_test_point_addr_map(chartInstance);
  testPointMappingInfo = get_test_point_mapping_info(chartInstance);
  testPointAddrMap = get_test_point_address_map(chartInstance);

  rtwCAPI_SetStaticMap(*testPointMappingInfo, &testPointMappingStaticInfo);
  rtwCAPI_SetLoggingStaticMap(*testPointMappingInfo, NULL);
  rtwCAPI_SetInstanceLoggingInfo(*testPointMappingInfo, NULL);
  rtwCAPI_SetPath(*testPointMappingInfo, "");
  rtwCAPI_SetFullPath(*testPointMappingInfo, NULL);
  rtwCAPI_SetDataAddressMap(*testPointMappingInfo, testPointAddrMap);
  rtwCAPI_SetChildMMIArray(*testPointMappingInfo, NULL);
  rtwCAPI_SetChildMMIArrayLen(*testPointMappingInfo, 0);

  ssSetModelMappingInfoPtr(S, testPointMappingInfo);
}

