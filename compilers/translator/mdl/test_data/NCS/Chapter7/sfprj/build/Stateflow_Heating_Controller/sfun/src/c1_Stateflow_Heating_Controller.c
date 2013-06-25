/* Include files */
#include "Stateflow_Heating_Controller_sfun.h"
#include "c1_Stateflow_Heating_Controller.h"
#define CHARTINSTANCE_CHARTNUMBER       (chartInstance.chartNumber)
#define CHARTINSTANCE_INSTANCENUMBER    (chartInstance.instanceNumber)
#include "Stateflow_Heating_Controller_sfun_debug_macros.h"

/* Type Definitions */

/* Named Constants */
#define c1_event_tic                    (4U)
#define c1_event_temperature            (0U)
#define c1_event_time                   (1U)
#define c1_event_next                   (3U)
#define c1_event_run                    (2U)
#define c1_IN_NO_ACTIVE_CHILD           (0)
#define c1_IN_Start                     (2)
#define c1_IN_Output                    (1)
#define c1_IN_Output_Time               (6)
#define c1_b_IN_Start                   (9)
#define c1_IN_Minutes2                  (5)
#define c1_IN_Hour1                     (2)
#define c1_IN_Hour2                     (3)
#define c1_IN_Minutes1                  (4)
#define c1_IN_Tens1                     (11)
#define c1_IN_Tens2                     (12)
#define c1_IN_Temperature               (10)
#define c1_IN_SetTemp                   (7)
#define c1_IN_SetTime                   (8)
#define c1_IN_Wait1                     (13)
#define c1_IN_Wait2                     (14)
#define c1_IN_Wait3                     (15)
#define c1_IN_Wait4                     (16)
#define c1_IN_AMPM                      (1)

/* Variable Declarations */

/* Variable Definitions */
static SFc1_Stateflow_Heating_ControllerInstanceStruct chartInstance;

/* Function Declarations */
static void initialize_c1_Stateflow_Heating_Controller(void);
static void initialize_params_c1_Stateflow_Heating_Controller(void);
static void enable_c1_Stateflow_Heating_Controller(void);
static void disable_c1_Stateflow_Heating_Controller(void);
static void finalize_c1_Stateflow_Heating_Controller(void);
static void sf_c1_Stateflow_Heating_Controller(void);
static void c1_c1_Stateflow_Heating_Controller(void);
static void c1_Start(void);
static void c1_Process_Buttons(void);
static void c1_Tens1(void);
static void c1_Tens2(void);
static void c1_Temperature(void);
static void c1_SetTime(void);
static void c1_Wait1(void);
static void c1_Wait2(void);
static void c1_Wait3(void);
static void c1_Wait4(void);
static void init_script_number_translation(uint32_T c1_machineNumber, uint32_T
 c1_chartNumber);
static void init_test_point_addr_map(void);
static void **get_test_point_address_map(void);
static rtwCAPI_ModelMappingInfo *get_test_point_mapping_info(void);
static void init_dsm_address_info(void);

/* Function Definitions */
static void initialize_c1_Stateflow_Heating_Controller(void)
{
  int32_T c1_i0;
  int32_T c1_i1;
  real_T *c1_SetClock;
  real_T *c1_Time;
  real_T *c1_Reset;
  real_T (*c1_SetTemps)[2];
  real_T (*c1_Command)[2];
  c1_Time = (real_T *)ssGetOutputPortSignal(chartInstance.S, 2);
  c1_SetClock = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
  c1_SetTemps = (real_T (*)[2])ssGetOutputPortSignal(chartInstance.S, 4);
  c1_Command = (real_T (*)[2])ssGetOutputPortSignal(chartInstance.S, 5);
  c1_Reset = (real_T *)ssGetOutputPortSignal(chartInstance.S, 3);
  _sfTime_ = (real_T)ssGetT(chartInstance.S);
  chartInstance.c1_is_active_Interactions = 0U;
  chartInstance.c1_is_Interactions = 0U;
  chartInstance.c1_tp_Interactions = 0U;
  chartInstance.c1_tp_Output = 0U;
  chartInstance.c1_tp_Start = 0U;
  chartInstance.c1_is_active_Process_Buttons = 0U;
  chartInstance.c1_is_Process_Buttons = 0U;
  chartInstance.c1_tp_Process_Buttons = 0U;
  chartInstance.c1_tp_AMPM = 0U;
  chartInstance.c1_tp_Hour1 = 0U;
  chartInstance.c1_tp_Hour2 = 0U;
  chartInstance.c1_tp_Minutes1 = 0U;
  chartInstance.c1_tp_Minutes2 = 0U;
  chartInstance.c1_tp_Output_Time = 0U;
  chartInstance.c1_tp_SetTemp = 0U;
  chartInstance.c1_tp_SetTime = 0U;
  chartInstance.c1_b_tp_Start = 0U;
  chartInstance.c1_tp_Temperature = 0U;
  chartInstance.c1_tp_Tens1 = 0U;
  chartInstance.c1_tp_Tens2 = 0U;
  chartInstance.c1_tp_Wait1 = 0U;
  chartInstance.c1_tp_Wait2 = 0U;
  chartInstance.c1_tp_Wait3 = 0U;
  chartInstance.c1_tp_Wait4 = 0U;
  chartInstance.c1_is_active_c1_Stateflow_Heating_Controller = 0U;
  chartInstance.c1_m1 = 0.0;
  chartInstance.c1_m2 = 0.0;
  chartInstance.c1_h1 = 0.0;
  chartInstance.c1_h2 = 0.0;
  chartInstance.c1_d = 1.0;
  chartInstance.c1_data = 0.0;
  chartInstance.c1_Zone = 1.0;
  if(!((boolean_T)cdrGetOutputPortReusable(chartInstance.S, 1) != 0)) {
    *c1_SetClock = 0.0;
  }
  if(!((boolean_T)cdrGetOutputPortReusable(chartInstance.S, 2) != 0)) {
    *c1_Time = 1.0;
  }
  if(!((boolean_T)cdrGetOutputPortReusable(chartInstance.S, 3) != 0)) {
    *c1_Reset = 0.0;
  }
  if(!((boolean_T)cdrGetOutputPortReusable(chartInstance.S, 4) != 0)) {
    for(c1_i0 = 0; c1_i0 < 2; c1_i0 = c1_i0 + 1) {
      (*c1_SetTemps)[c1_i0] = 70.0;
    }
  }
  if(!((boolean_T)cdrGetOutputPortReusable(chartInstance.S, 5) != 0)) {
    for(c1_i1 = 0; c1_i1 < 2; c1_i1 = c1_i1 + 1) {
      (*c1_Command)[c1_i1] = 0.0;
    }
  }
}

static void initialize_params_c1_Stateflow_Heating_Controller(void)
{
}

static void enable_c1_Stateflow_Heating_Controller(void)
{
}

static void disable_c1_Stateflow_Heating_Controller(void)
{
}

static void finalize_c1_Stateflow_Heating_Controller(void)
{
}

static void sf_c1_Stateflow_Heating_Controller(void)
{
  int32_T c1_i2;
  int32_T c1_i3;
  int32_T c1_i4;
  uint8_T c1_previousEvent;
  uint8_T c1_b_previousEvent;
  real_T *c1_SetClock;
  real_T *c1_Time;
  real_T *c1_Reset;
  real_T *c1_Setting;
  real_T *c1_PushButton;
  real_T *c1_Enter;
  real_T (*c1_SetTemps)[2];
  real32_T (*c1_MeasuredTemps)[2];
  real_T (*c1_Command)[2];
  int8_T *c1_tic;
  int8_T *c1_next;
  c1_tic = (int8_T *)*(ssGetInputPortSignalPtrs(chartInstance.S, 4) + 0);
  c1_next = (int8_T *)*(ssGetInputPortSignalPtrs(chartInstance.S, 4) + 1);
  c1_MeasuredTemps = (real32_T (*)[2])ssGetInputPortSignal(chartInstance.S, 3);
  c1_Time = (real_T *)ssGetOutputPortSignal(chartInstance.S, 2);
  c1_PushButton = (real_T *)ssGetInputPortSignal(chartInstance.S, 1);
  c1_Setting = (real_T *)ssGetInputPortSignal(chartInstance.S, 0);
  c1_Enter = (real_T *)ssGetInputPortSignal(chartInstance.S, 2);
  c1_SetClock = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
  c1_SetTemps = (real_T (*)[2])ssGetOutputPortSignal(chartInstance.S, 4);
  c1_Command = (real_T (*)[2])ssGetOutputPortSignal(chartInstance.S, 5);
  c1_Reset = (real_T *)ssGetOutputPortSignal(chartInstance.S, 3);
  _sfTime_ = (real_T)ssGetT(chartInstance.S);
  _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
  _SFD_DATA_RANGE_CHECK(*c1_Time, 2U);
  _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
  for(c1_i2 = 0; c1_i2 < 2; c1_i2 = c1_i2 + 1) {
    _SFD_DATA_RANGE_CHECK((*c1_SetTemps)[c1_i2], 13U);
  }
  _SFD_DATA_RANGE_CHECK(*c1_Setting, 7U);
  _SFD_DATA_RANGE_CHECK(*c1_PushButton, 5U);
  _SFD_DATA_RANGE_CHECK(*c1_Enter, 9U);
  for(c1_i3 = 0; c1_i3 < 2; c1_i3 = c1_i3 + 1) {
    _SFD_DATA_RANGE_CHECK((real_T)(*c1_MeasuredTemps)[c1_i3], 4U);
  }
  for(c1_i4 = 0; c1_i4 < 2; c1_i4 = c1_i4 + 1) {
    _SFD_DATA_RANGE_CHECK((*c1_Command)[c1_i4], 3U);
  }
  _SFD_DATA_RANGE_CHECK(chartInstance.c1_m1, 11U);
  _SFD_DATA_RANGE_CHECK(chartInstance.c1_m2, 15U);
  _SFD_DATA_RANGE_CHECK(chartInstance.c1_h1, 1U);
  _SFD_DATA_RANGE_CHECK(chartInstance.c1_h2, 10U);
  _SFD_DATA_RANGE_CHECK(chartInstance.c1_d, 12U);
  _SFD_DATA_RANGE_CHECK(chartInstance.c1_data, 6U);
  _SFD_DATA_RANGE_CHECK(chartInstance.c1_Zone, 8U);
  if(*c1_tic == 1) {
    c1_previousEvent = _sfEvent_;
    _sfEvent_ = c1_event_tic;
    _SFD_CE_CALL(EVENT_BEFORE_BROADCAST_TAG,c1_event_tic);
    c1_c1_Stateflow_Heating_Controller();
    _SFD_CE_CALL(EVENT_AFTER_BROADCAST_TAG,c1_event_tic);
    _sfEvent_ = c1_previousEvent;
  }
  if(*c1_next == 1) {
    c1_b_previousEvent = _sfEvent_;
    _sfEvent_ = c1_event_next;
    _SFD_CE_CALL(EVENT_BEFORE_BROADCAST_TAG,c1_event_next);
    c1_c1_Stateflow_Heating_Controller();
    _SFD_CE_CALL(EVENT_AFTER_BROADCAST_TAG,c1_event_next);
    _sfEvent_ = c1_b_previousEvent;
  }
  sf_debug_check_for_state_inconsistency(_Stateflow_Heating_ControllerMachineNumber_,
   chartInstance.chartNumber, chartInstance.
   instanceNumber);
}

static void c1_c1_Stateflow_Heating_Controller(void)
{
  uint8_T c1_previousEvent;
  int32_T c1_i5;
  int32_T c1_i6;
  uint8_T c1_b_previousEvent;
  int32_T c1_i7;
  int32_T c1_i8;
  uint8_T c1_c_previousEvent;
  int32_T c1_i9;
  int32_T c1_i10;
  real_T *c1_SetClock;
  real_T *c1_Setting;
  real_T *c1_Reset;
  real_T (*c1_Command)[2];
  real_T (*c1_SetTemps)[2];
  real32_T (*c1_MeasuredTemps)[2];
  c1_MeasuredTemps = (real32_T (*)[2])ssGetInputPortSignal(chartInstance.S, 3);
  c1_Setting = (real_T *)ssGetInputPortSignal(chartInstance.S, 0);
  c1_SetClock = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
  c1_SetTemps = (real_T (*)[2])ssGetOutputPortSignal(chartInstance.S, 4);
  c1_Command = (real_T (*)[2])ssGetOutputPortSignal(chartInstance.S, 5);
  c1_Reset = (real_T *)ssGetOutputPortSignal(chartInstance.S, 3);
  _SFD_CC_CALL(CHART_ENTER_DURING_FUNCTION_TAG,0);
  if(_sfEvent_ == c1_event_next) {
    if(chartInstance.c1_temporalCounter_i1 < 63) {
      chartInstance.c1_temporalCounter_i1 =
        (uint8_T)(chartInstance.c1_temporalCounter_i1 + 1);
    }
  }
  if(chartInstance.c1_is_active_c1_Stateflow_Heating_Controller == 0) {
    _SFD_CC_CALL(CHART_ENTER_ENTRY_FUNCTION_TAG,0);
    chartInstance.c1_is_active_c1_Stateflow_Heating_Controller = 1U;
    _SFD_CC_CALL(EXIT_OUT_OF_FUNCTION_TAG,0);
    chartInstance.c1_is_active_Interactions = 1U;
    _SFD_CS_CALL(STATE_ACTIVE_TAG,17);
    chartInstance.c1_tp_Interactions = 1U;
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,20);
    _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,20);
    chartInstance.c1_is_Interactions = (uint8_T)c1_IN_Start;
    _SFD_CS_CALL(STATE_ACTIVE_TAG,1);
    chartInstance.c1_tp_Start = 1U;
    chartInstance.c1_is_active_Process_Buttons = 1U;
    _SFD_CS_CALL(STATE_ACTIVE_TAG,5);
    chartInstance.c1_tp_Process_Buttons = 1U;
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,25);
    _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,25);
    if(chartInstance.c1_is_Process_Buttons != 9) {
      chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
      chartInstance.c1_b_tp_Start = 1U;
      *c1_SetClock = 0.0;
      _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
    }
  } else {
    _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,17);
    if(chartInstance.c1_is_active_Interactions != 0) {
      switch(chartInstance.c1_is_Interactions) {
       case c1_IN_Output:
        CV_STATE_EVAL(17,0,1);
        _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,13);
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,4);
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,4);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,13);
        chartInstance.c1_tp_Output = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,13);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,13);
        chartInstance.c1_is_Interactions = (uint8_T)c1_IN_Start;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,1);
        chartInstance.c1_tp_Start = 1U;
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,13);
        break;
       case c1_IN_Start:
        CV_STATE_EVAL(17,0,2);
        _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,1);
        if(chartInstance.c1_is_Interactions == 2) {
          _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,32);
          if(CV_TRANSITION_EVAL(32U, (_SFD_CCP_CALL(32,0,((_sfEvent_ ==
                c1_event_tic)!=0)) != 0) && (_SFD_CCP_CALL(32,1,((*c1_Setting ==
                1.0)!=0))
             != 0)) != 0U != 0) {
            if(sf_debug_transition_conflict_check_enabled()) {
              unsigned int transitionList[3];
              unsigned int numTransitions=1;
              transitionList[0] = 32;
              sf_debug_transition_conflict_check_begin();
              if((_sfEvent_ == c1_event_tic) && (*c1_Setting == 3.0)) {
                transitionList[numTransitions] = 26;
                numTransitions++;
              }
              if((_sfEvent_ == c1_event_tic) && (*c1_Setting == 2.0)) {
                transitionList[numTransitions] = 27;
                numTransitions++;
              }
              sf_debug_transition_conflict_check_end();
              if(numTransitions>1) {
                _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
              }
            }
            _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,32);
            _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,1);
            chartInstance.c1_tp_Start = 0U;
            chartInstance.c1_is_Interactions = (uint8_T)c1_IN_NO_ACTIVE_CHILD;
            _SFD_CS_CALL(STATE_INACTIVE_TAG,1);
            _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,1);
            c1_previousEvent = _sfEvent_;
            _sfEvent_ = c1_event_run;
            _SFD_CE_CALL(EVENT_BEFORE_BROADCAST_TAG,c1_event_run);
            c1_Process_Buttons();
            _SFD_CE_CALL(EVENT_AFTER_BROADCAST_TAG,c1_event_run);
            _sfEvent_ = c1_previousEvent;
            if(chartInstance.c1_is_Interactions != 1) {
              chartInstance.c1_is_Interactions = (uint8_T)c1_IN_Output;
              _SFD_CS_CALL(STATE_ACTIVE_TAG,13);
              chartInstance.c1_tp_Output = 1U;
              for(c1_i5 = 0; c1_i5 < 2; c1_i5 = c1_i5 + 1) {
                (*c1_Command)[c1_i5] = (*c1_SetTemps)[c1_i5] -
                  (real_T)(*c1_MeasuredTemps)[c1_i5];
              }
              for(c1_i6 = 0; c1_i6 < 2; c1_i6 = c1_i6 + 1) {
                _SFD_DATA_RANGE_CHECK((*c1_Command)[c1_i6], 3U);
              }
              *c1_Reset = 0.0;
              _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
            }
          } else {
            _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,26);
            if(CV_TRANSITION_EVAL(26U, (_SFD_CCP_CALL(26,0,((_sfEvent_ ==
                  c1_event_tic)!=0)) != 0) && (_SFD_CCP_CALL(26,1,((*c1_Setting
                  == 3.0)!=0))
               != 0)) != 0U != 0) {
              if(sf_debug_transition_conflict_check_enabled()) {
                unsigned int transitionList[2];
                unsigned int numTransitions=1;
                transitionList[0] = 26;
                sf_debug_transition_conflict_check_begin();
                if((_sfEvent_ == c1_event_tic) && (*c1_Setting == 2.0)) {
                  transitionList[numTransitions] = 27;
                  numTransitions++;
                }
                sf_debug_transition_conflict_check_end();
                if(numTransitions>1) {
                  _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
                }
              }
              _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,26);
              _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,1);
              chartInstance.c1_tp_Start = 0U;
              chartInstance.c1_is_Interactions = (uint8_T)c1_IN_NO_ACTIVE_CHILD;
              _SFD_CS_CALL(STATE_INACTIVE_TAG,1);
              _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,1);
              c1_b_previousEvent = _sfEvent_;
              _sfEvent_ = c1_event_temperature;
              _SFD_CE_CALL(EVENT_BEFORE_BROADCAST_TAG,c1_event_temperature);
              c1_Process_Buttons();
              _SFD_CE_CALL(EVENT_AFTER_BROADCAST_TAG,c1_event_temperature);
              _sfEvent_ = c1_b_previousEvent;
              if(chartInstance.c1_is_Interactions != 1) {
                chartInstance.c1_is_Interactions = (uint8_T)c1_IN_Output;
                _SFD_CS_CALL(STATE_ACTIVE_TAG,13);
                chartInstance.c1_tp_Output = 1U;
                for(c1_i7 = 0; c1_i7 < 2; c1_i7 = c1_i7 + 1) {
                  (*c1_Command)[c1_i7] = (*c1_SetTemps)[c1_i7] -
                    (real_T)(*c1_MeasuredTemps)[c1_i7];
                }
                for(c1_i8 = 0; c1_i8 < 2; c1_i8 = c1_i8 + 1) {
                  _SFD_DATA_RANGE_CHECK((*c1_Command)[c1_i8], 3U);
                }
                *c1_Reset = 0.0;
                _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
              }
            } else {
              _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,27);
              if(CV_TRANSITION_EVAL(27U, (_SFD_CCP_CALL(27,0,((_sfEvent_ ==
                    c1_event_tic)!=0)) != 0) &&
                (_SFD_CCP_CALL(27,1,((*c1_Setting == 2.0)!=0))
                 != 0)) != 0U != 0) {
                _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,27);
                _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,1);
                chartInstance.c1_tp_Start = 0U;
                chartInstance.c1_is_Interactions =
                  (uint8_T)c1_IN_NO_ACTIVE_CHILD;
                _SFD_CS_CALL(STATE_INACTIVE_TAG,1);
                _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,1);
                c1_c_previousEvent = _sfEvent_;
                _sfEvent_ = c1_event_time;
                _SFD_CE_CALL(EVENT_BEFORE_BROADCAST_TAG,c1_event_time);
                c1_Process_Buttons();
                _SFD_CE_CALL(EVENT_AFTER_BROADCAST_TAG,c1_event_time);
                _sfEvent_ = c1_c_previousEvent;
                chartInstance.c1_is_Interactions = (uint8_T)c1_IN_Output;
                _SFD_CS_CALL(STATE_ACTIVE_TAG,13);
                chartInstance.c1_tp_Output = 1U;
                for(c1_i9 = 0; c1_i9 < 2; c1_i9 = c1_i9 + 1) {
                  (*c1_Command)[c1_i9] = (*c1_SetTemps)[c1_i9] -
                    (real_T)(*c1_MeasuredTemps)[c1_i9];
                }
                for(c1_i10 = 0; c1_i10 < 2; c1_i10 = c1_i10 + 1) {
                  _SFD_DATA_RANGE_CHECK((*c1_Command)[c1_i10], 3U);
                }
                *c1_Reset = 0.0;
                _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
              }
            }
          }
        }
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,1);
        break;
       default:
        CV_STATE_EVAL(17,0,0);
        chartInstance.c1_is_Interactions = (uint8_T)c1_IN_NO_ACTIVE_CHILD;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,13);
        break;
      }
    }
    _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,17);
    c1_Process_Buttons();
  }
  _SFD_CC_CALL(EXIT_OUT_OF_FUNCTION_TAG,0);
}

static void c1_Start(void)
{
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,18);
  if(chartInstance.c1_is_Process_Buttons == 9) {
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,3);
    if(CV_TRANSITION_EVAL(3U, (int32_T)_SFD_CCP_CALL(3,0,((_sfEvent_ ==
         c1_event_time)!=0))) != 0U != 0) {
      if(sf_debug_transition_conflict_check_enabled()) {
        unsigned int transitionList[2];
        unsigned int numTransitions=1;
        transitionList[0] = 3;
        sf_debug_transition_conflict_check_begin();
        if(_sfEvent_ == c1_event_temperature) {
          transitionList[numTransitions] = 37;
          numTransitions++;
        }
        sf_debug_transition_conflict_check_end();
        if(numTransitions>1) {
          _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
        }
      }
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,3);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,18);
      chartInstance.c1_b_tp_Start = 0U;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,18);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,18);
      chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_SetTime;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,9);
      chartInstance.c1_tp_SetTime = 1U;
    } else {
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,37);
      if(CV_TRANSITION_EVAL(37U, (int32_T)_SFD_CCP_CALL(37,0,((_sfEvent_ ==
           c1_event_temperature)!=0))) != 0U != 0) {
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,37);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,18);
        chartInstance.c1_b_tp_Start = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,18);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,18);
        chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_Temperature;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,11);
        chartInstance.c1_tp_Temperature = 1U;
      }
    }
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,18);
}

static void c1_Process_Buttons(void)
{
  real_T *c1_PushButton;
  real_T *c1_Reset;
  real_T *c1_Enter;
  real_T *c1_Time;
  real_T *c1_SetClock;
  real_T (*c1_SetTemps)[2];
  c1_Time = (real_T *)ssGetOutputPortSignal(chartInstance.S, 2);
  c1_PushButton = (real_T *)ssGetInputPortSignal(chartInstance.S, 1);
  c1_Enter = (real_T *)ssGetInputPortSignal(chartInstance.S, 2);
  c1_SetClock = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
  c1_SetTemps = (real_T (*)[2])ssGetOutputPortSignal(chartInstance.S, 4);
  c1_Reset = (real_T *)ssGetOutputPortSignal(chartInstance.S, 3);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,5);
  if(chartInstance.c1_is_active_Process_Buttons != 0) {
    switch(chartInstance.c1_is_Process_Buttons) {
     case c1_IN_AMPM:
      CV_STATE_EVAL(5,0,1);
      _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,7);
      if(chartInstance.c1_is_Process_Buttons == 1) {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,35);
        if(CV_TRANSITION_EVAL(35U, (_SFD_CCP_CALL(35,0,((_sfEvent_ ==
              c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(35,1,((*c1_Enter ==
              1.0)!=0))
           != 0)) != 0U != 0) {
          _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,35);
          _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,11);
          if(CV_TRANSITION_EVAL(11U, (int32_T)_SFD_CCP_CALL(11,0,((*c1_Time >
               100.0)!=0))) != 0U != 0) {
            _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,11);
            _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,7);
            chartInstance.c1_tp_AMPM = 0U;
            _SFD_CS_CALL(STATE_INACTIVE_TAG,7);
            _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,7);
            *c1_Time = *c1_Time - 100.0;
            _SFD_DATA_RANGE_CHECK(*c1_Time, 2U);
            chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_AMPM;
            _SFD_CS_CALL(STATE_ACTIVE_TAG,7);
            chartInstance.c1_temporalCounter_i1 = 0U;
            chartInstance.c1_tp_AMPM = 1U;
            *c1_Reset = 1.0;
            _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
          } else {
            _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,30);
            _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,30);
            _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,7);
            chartInstance.c1_tp_AMPM = 0U;
            _SFD_CS_CALL(STATE_INACTIVE_TAG,7);
            _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,7);
            *c1_Time = *c1_Time + 100.0;
            _SFD_DATA_RANGE_CHECK(*c1_Time, 2U);
            chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_AMPM;
            _SFD_CS_CALL(STATE_ACTIVE_TAG,7);
            chartInstance.c1_temporalCounter_i1 = 0U;
            chartInstance.c1_tp_AMPM = 1U;
            *c1_Reset = 1.0;
            _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
          }
        } else {
          _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,16);
          if(CV_TRANSITION_EVAL(16U, (_SFD_CCP_CALL(16,0,((_sfEvent_ ==
                c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(16,1,((chartInstance.
                c1_temporalCounter_i1 >= 45)!=0)) != 0)) != 0U != 0) {
            _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,16);
            _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,7);
            chartInstance.c1_tp_AMPM = 0U;
            _SFD_CS_CALL(STATE_INACTIVE_TAG,7);
            _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,7);
            *c1_SetClock = 0.0;
            _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
            _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,25);
            _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,25);
            chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
            _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
            chartInstance.c1_b_tp_Start = 1U;
            *c1_SetClock = 0.0;
            _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
          }
        }
      }
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,7);
      break;
     case c1_IN_Hour1:
      CV_STATE_EVAL(5,0,2);
      _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,0);
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,2);
      if(CV_TRANSITION_EVAL(2U, (_SFD_CCP_CALL(2,0,((_sfEvent_ ==
            c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(2,1,((*c1_PushButton ==
            -1.0)!=0))
         != 0)) != 0U != 0) {
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,2);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,0);
        chartInstance.c1_tp_Hour1 = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,0);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,0);
        chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_Wait3;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,8);
        chartInstance.c1_temporalCounter_i1 = 0U;
        chartInstance.c1_tp_Wait3 = 1U;
      } else {
        *c1_Reset = 1.0;
        _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
      }
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,0);
      break;
     case c1_IN_Hour2:
      CV_STATE_EVAL(5,0,3);
      _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,4);
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,17);
      if(CV_TRANSITION_EVAL(17U, (_SFD_CCP_CALL(17,0,((_sfEvent_ ==
            c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(17,1,((*c1_PushButton ==

            -1.0)!=0)) != 0)) != 0U != 0) {
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,17);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,4);
        chartInstance.c1_tp_Hour2 = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,4);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,4);
        chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_Wait2;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,3);
        chartInstance.c1_temporalCounter_i1 = 0U;
        chartInstance.c1_tp_Wait2 = 1U;
      } else {
        *c1_Reset = 1.0;
        _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
      }
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,4);
      break;
     case c1_IN_Minutes1:
      CV_STATE_EVAL(5,0,4);
      _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,19);
      if(chartInstance.c1_is_Process_Buttons == 4) {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,5);
        if(CV_TRANSITION_EVAL(5U, (_SFD_CCP_CALL(5,0,((_sfEvent_ ==
              c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(5,1,((*c1_Enter ==
              1.0)!=0))
           != 0)) != 0U != 0) {
          _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,5);
          _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,19);
          chartInstance.c1_tp_Minutes1 = 0U;
          _SFD_CS_CALL(STATE_INACTIVE_TAG,19);
          _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,19);
          chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_Output_Time;
          _SFD_CS_CALL(STATE_ACTIVE_TAG,16);
          chartInstance.c1_tp_Output_Time = 1U;
          *c1_Time = (10.0 * chartInstance.c1_h2 + chartInstance.c1_h1) + (10.0
            * chartInstance.c1_m2 + chartInstance.c1_m1) / 100.0;
          _SFD_DATA_RANGE_CHECK(*c1_Time, 2U);
          *c1_SetClock = 1.0;
          _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
        }
      }
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,19);
      break;
     case c1_IN_Minutes2:
      CV_STATE_EVAL(5,0,5);
      _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,15);
      if(chartInstance.c1_is_Process_Buttons == 5) {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,8);
        if(CV_TRANSITION_EVAL(8U, (_SFD_CCP_CALL(8,0,((_sfEvent_ ==
              c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(8,1,((*c1_PushButton
              == -1.0)!=0))
           != 0)) != 0U != 0) {
          _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,8);
          _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,15);
          chartInstance.c1_tp_Minutes2 = 0U;
          _SFD_CS_CALL(STATE_INACTIVE_TAG,15);
          _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,15);
          chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_Wait4;
          _SFD_CS_CALL(STATE_ACTIVE_TAG,2);
          chartInstance.c1_temporalCounter_i1 = 0U;
          chartInstance.c1_tp_Wait4 = 1U;
        } else {
          *c1_Reset = 1.0;
          _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
        }
      }
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,15);
      break;
     case c1_IN_Output_Time:
      CV_STATE_EVAL(5,0,6);
      _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,16);
      if(chartInstance.c1_is_Process_Buttons == 6) {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,10);
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,10);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,16);
        chartInstance.c1_tp_Output_Time = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,16);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,16);
        chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_AMPM;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,7);
        chartInstance.c1_temporalCounter_i1 = 0U;
        chartInstance.c1_tp_AMPM = 1U;
        *c1_Reset = 1.0;
        _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
      }
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,16);
      break;
     case c1_IN_SetTemp:
      CV_STATE_EVAL(5,0,7);
      _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,6);
      if(chartInstance.c1_is_Process_Buttons == 7) {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,23);
        if(CV_TRANSITION_EVAL(23U,
          (int32_T)_SFD_CCP_CALL(23,0,((chartInstance.c1_Zone == 2.0)!=0))) !=
         0U != 0) {
          if(sf_debug_transition_conflict_check_enabled()) {
            unsigned int transitionList[2];
            unsigned int numTransitions=1;
            transitionList[0] = 23;
            sf_debug_transition_conflict_check_begin();
            if(chartInstance.c1_Zone == 1.0) {
              transitionList[numTransitions] = 6;
              numTransitions++;
            }
            sf_debug_transition_conflict_check_end();
            if(numTransitions>1) {
              _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
            }
          }
          _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,23);
          _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,6);
          chartInstance.c1_tp_SetTemp = 0U;
          _SFD_CS_CALL(STATE_INACTIVE_TAG,6);
          _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,6);
          (*c1_SetTemps)[1] = 10.0 * chartInstance.c1_m2 + chartInstance.c1_m1;
          _SFD_DATA_RANGE_CHECK((*c1_SetTemps)[1], 13U);
          _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,25);
          _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,25);
          chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
          _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
          chartInstance.c1_b_tp_Start = 1U;
          *c1_SetClock = 0.0;
          _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
        } else {
          _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,6);
          if(CV_TRANSITION_EVAL(6U,
            (int32_T)_SFD_CCP_CALL(6,0,((chartInstance.c1_Zone == 1.0)!=0))) !=
           0U != 0) {
            _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,6);
            _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,6);
            chartInstance.c1_tp_SetTemp = 0U;
            _SFD_CS_CALL(STATE_INACTIVE_TAG,6);
            _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,6);
            (*c1_SetTemps)[0] = 10.0 * chartInstance.c1_m2 + chartInstance.c1_m1;
            _SFD_DATA_RANGE_CHECK((*c1_SetTemps)[0], 13U);
            _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,25);
            _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,25);
            chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
            _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
            chartInstance.c1_b_tp_Start = 1U;
            *c1_SetClock = 0.0;
            _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
          }
        }
      }
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,6);
      break;
     case c1_IN_SetTime:
      CV_STATE_EVAL(5,0,8);
      c1_SetTime();
      break;
     case c1_b_IN_Start:
      CV_STATE_EVAL(5,0,9);
      c1_Start();
      break;
     case c1_IN_Temperature:
      CV_STATE_EVAL(5,0,10);
      c1_Temperature();
      break;
     case c1_IN_Tens1:
      CV_STATE_EVAL(5,0,11);
      c1_Tens1();
      break;
     case c1_IN_Tens2:
      CV_STATE_EVAL(5,0,12);
      c1_Tens2();
      break;
     case c1_IN_Wait1:
      CV_STATE_EVAL(5,0,13);
      c1_Wait1();
      break;
     case c1_IN_Wait2:
      CV_STATE_EVAL(5,0,14);
      c1_Wait2();
      break;
     case c1_IN_Wait3:
      CV_STATE_EVAL(5,0,15);
      c1_Wait3();
      break;
     case c1_IN_Wait4:
      CV_STATE_EVAL(5,0,16);
      c1_Wait4();
      break;
     default:
      CV_STATE_EVAL(5,0,0);
      chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_NO_ACTIVE_CHILD;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,7);
      break;
    }
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,5);
}

static void c1_Tens1(void)
{
  real_T *c1_PushButton;
  real_T *c1_Reset;
  c1_PushButton = (real_T *)ssGetInputPortSignal(chartInstance.S, 1);
  c1_Reset = (real_T *)ssGetOutputPortSignal(chartInstance.S, 3);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,14);
  if(chartInstance.c1_is_Process_Buttons == 11) {
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,1);
    if(CV_TRANSITION_EVAL(1U, (_SFD_CCP_CALL(1,0,((_sfEvent_ ==
          c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(1,1,((*c1_PushButton ==
          -1.0)!=0))
       != 0)) != 0U != 0) {
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,1);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,14);
      chartInstance.c1_tp_Tens1 = 0U;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,14);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,14);
      chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_Wait1;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,12);
      chartInstance.c1_temporalCounter_i1 = 0U;
      chartInstance.c1_tp_Wait1 = 1U;
    } else {
      *c1_Reset = 1.0;
      _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
    }
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,14);
}

static void c1_Tens2(void)
{
  real_T *c1_Enter;
  real_T *c1_Reset;
  c1_Enter = (real_T *)ssGetInputPortSignal(chartInstance.S, 2);
  c1_Reset = (real_T *)ssGetOutputPortSignal(chartInstance.S, 3);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,10);
  if(chartInstance.c1_is_Process_Buttons == 12) {
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,12);
    if(CV_TRANSITION_EVAL(12U, (_SFD_CCP_CALL(12,0,((_sfEvent_ ==
          c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(12,1,((*c1_Enter ==
          1.0)!=0))
       != 0)) != 0U != 0) {
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,12);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,10);
      chartInstance.c1_tp_Tens2 = 0U;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,10);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,10);
      *c1_Reset = 1.0;
      _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
      chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_SetTemp;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,6);
      chartInstance.c1_tp_SetTemp = 1U;
    }
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,10);
}

static void c1_Temperature(void)
{
  real_T *c1_Enter;
  real_T *c1_Reset;
  real_T *c1_PushButton;
  real_T *c1_SetClock;
  c1_PushButton = (real_T *)ssGetInputPortSignal(chartInstance.S, 1);
  c1_Enter = (real_T *)ssGetInputPortSignal(chartInstance.S, 2);
  c1_SetClock = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
  c1_Reset = (real_T *)ssGetOutputPortSignal(chartInstance.S, 3);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,11);
  if(chartInstance.c1_is_Process_Buttons == 10) {
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,28);
    if(CV_TRANSITION_EVAL(28U, (_SFD_CCP_CALL(28,0,((_sfEvent_ ==
          c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(28,1,((*c1_Enter ==
          1.0)!=0))
       != 0)) != 0U != 0) {
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,28);
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,9);
      if(CV_TRANSITION_EVAL(9U,
        (int32_T)_SFD_CCP_CALL(9,0,((chartInstance.c1_Zone == 1.0)!=0))) != 0U
       != 0) {
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,9);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,11);
        chartInstance.c1_tp_Temperature = 0U;
        chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_NO_ACTIVE_CHILD;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,11);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,11);
        chartInstance.c1_Zone = 2.0;
        _SFD_DATA_RANGE_CHECK(chartInstance.c1_Zone, 8U);
        *c1_Reset = 1.0;
        _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,25);
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,25);
        if(chartInstance.c1_is_Process_Buttons != 9) {
          chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
          _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
          chartInstance.c1_b_tp_Start = 1U;
          *c1_SetClock = 0.0;
          _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
        }
      } else {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,24);
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,24);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,11);
        chartInstance.c1_tp_Temperature = 0U;
        chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_NO_ACTIVE_CHILD;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,11);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,11);
        chartInstance.c1_Zone = 1.0;
        _SFD_DATA_RANGE_CHECK(chartInstance.c1_Zone, 8U);
        *c1_Reset = 1.0;
        _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,25);
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,25);
        if(chartInstance.c1_is_Process_Buttons != 9) {
          chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
          _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
          chartInstance.c1_b_tp_Start = 1U;
          *c1_SetClock = 0.0;
          _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
        }
      }
    } else {
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,7);
      if(CV_TRANSITION_EVAL(7U, (int32_T)_SFD_CCP_CALL(7,0,((_sfEvent_ ==
           c1_event_run)!=0))) != 0U != 0) {
        if(sf_debug_transition_conflict_check_enabled()) {
          unsigned int transitionList[2];
          unsigned int numTransitions=1;
          transitionList[0] = 7;
          sf_debug_transition_conflict_check_begin();
          if(_sfEvent_ == c1_event_time) {
            transitionList[numTransitions] = 34;
            numTransitions++;
          }
          sf_debug_transition_conflict_check_end();
          if(numTransitions>1) {
            _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
          }
        }
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,7);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,11);
        chartInstance.c1_tp_Temperature = 0U;
        chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_NO_ACTIVE_CHILD;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,11);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,11);
        if(chartInstance.c1_is_Process_Buttons != 9) {
          chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
          _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
          chartInstance.c1_b_tp_Start = 1U;
          *c1_SetClock = 0.0;
          _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
        }
      } else {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,34);
        if(CV_TRANSITION_EVAL(34U, (int32_T)_SFD_CCP_CALL(34,0,((_sfEvent_ ==
             c1_event_time)!=0))) != 0U != 0) {
          _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,34);
          _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,11);
          chartInstance.c1_tp_Temperature = 0U;
          chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_NO_ACTIVE_CHILD;
          _SFD_CS_CALL(STATE_INACTIVE_TAG,11);
          _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,11);
          if(chartInstance.c1_is_Process_Buttons != 9) {
            chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
            _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
            chartInstance.c1_b_tp_Start = 1U;
            *c1_SetClock = 0.0;
            _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
          }
        } else {
          _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,14);
          if(CV_TRANSITION_EVAL(14U, (int32_T)_SFD_CCP_CALL(14,0,((*c1_Enter ==
               -1.0)!=0))) != 0U != 0) {
            _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,14);
            _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,22);
            if(CV_TRANSITION_EVAL(22U, (_SFD_CCP_CALL(22,0,((_sfEvent_ ==
                  c1_event_tic)!=0)) != 0) &&
              (_SFD_CCP_CALL(22,1,((*c1_PushButton >=
                  0.0)!=0)) != 0)) != 0U != 0) {
              _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,22);
              _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,11);
              chartInstance.c1_tp_Temperature = 0U;
              _SFD_CS_CALL(STATE_INACTIVE_TAG,11);
              _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,11);
              chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_Tens1;
              _SFD_CS_CALL(STATE_ACTIVE_TAG,14);
              chartInstance.c1_tp_Tens1 = 1U;
              chartInstance.c1_m2 = *c1_PushButton;
              _SFD_DATA_RANGE_CHECK(chartInstance.c1_m2, 15U);
            }
          }
        }
      }
    }
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,11);
}

static void c1_SetTime(void)
{
  real_T *c1_PushButton;
  real_T *c1_SetClock;
  c1_PushButton = (real_T *)ssGetInputPortSignal(chartInstance.S, 1);
  c1_SetClock = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,9);
  if(chartInstance.c1_is_Process_Buttons == 8) {
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,29);
    if(CV_TRANSITION_EVAL(29U, (_SFD_CCP_CALL(29,0,((_sfEvent_ ==
          c1_event_tic)!=0)) != 0) && (_SFD_CCP_CALL(29,1,((*c1_PushButton >=
          0.0)!=0)) != 0)) != 0U != 0) {
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,29);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,9);
      chartInstance.c1_tp_SetTime = 0U;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,9);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,9);
      chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_Hour2;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,4);
      chartInstance.c1_tp_Hour2 = 1U;
      chartInstance.c1_h2 = *c1_PushButton;
      _SFD_DATA_RANGE_CHECK(chartInstance.c1_h2, 10U);
    } else {
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,15);
      if(CV_TRANSITION_EVAL(15U, (int32_T)_SFD_CCP_CALL(15,0,((_sfEvent_ ==
           c1_event_temperature)!=0))) != 0U != 0) {
        if(sf_debug_transition_conflict_check_enabled()) {
          unsigned int transitionList[2];
          unsigned int numTransitions=1;
          transitionList[0] = 15;
          sf_debug_transition_conflict_check_begin();
          if(_sfEvent_ == c1_event_run) {
            transitionList[numTransitions] = 31;
            numTransitions++;
          }
          sf_debug_transition_conflict_check_end();
          if(numTransitions>1) {
            _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
          }
        }
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,15);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,9);
        chartInstance.c1_tp_SetTime = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,9);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,9);
        chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
        chartInstance.c1_b_tp_Start = 1U;
        *c1_SetClock = 0.0;
        _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
      } else {
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,31);
        if(CV_TRANSITION_EVAL(31U, (int32_T)_SFD_CCP_CALL(31,0,((_sfEvent_ ==
             c1_event_run)!=0))) != 0U != 0) {
          _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,31);
          _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,9);
          chartInstance.c1_tp_SetTime = 0U;
          _SFD_CS_CALL(STATE_INACTIVE_TAG,9);
          _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,9);
          chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
          _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
          chartInstance.c1_b_tp_Start = 1U;
          *c1_SetClock = 0.0;
          _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
        }
      }
    }
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,9);
}

static void c1_Wait1(void)
{
  real_T *c1_PushButton;
  real_T *c1_SetClock;
  c1_PushButton = (real_T *)ssGetInputPortSignal(chartInstance.S, 1);
  c1_SetClock = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,12);
  if(chartInstance.c1_is_Process_Buttons == 13) {
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,0);
    if(CV_TRANSITION_EVAL(0U, (_SFD_CCP_CALL(0,0,((_sfEvent_ ==
          c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(0,1,((*c1_PushButton >=
          0.0)!=0))
       != 0)) != 0U != 0) {
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,0);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,12);
      chartInstance.c1_tp_Wait1 = 0U;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,12);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,12);
      chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_Tens2;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,10);
      chartInstance.c1_tp_Tens2 = 1U;
      chartInstance.c1_m1 = *c1_PushButton;
      _SFD_DATA_RANGE_CHECK(chartInstance.c1_m1, 11U);
    } else {
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,38);
      if(CV_TRANSITION_EVAL(38U, (_SFD_CCP_CALL(38,0,((_sfEvent_ ==
            c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(38,1,((chartInstance.
            c1_temporalCounter_i1 >= 45)!=0)) != 0)) != 0U != 0) {
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,38);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,12);
        chartInstance.c1_tp_Wait1 = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,12);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,12);
        _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,25);
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,25);
        chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
        chartInstance.c1_b_tp_Start = 1U;
        *c1_SetClock = 0.0;
        _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
      }
    }
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,12);
}

static void c1_Wait2(void)
{
  real_T *c1_PushButton;
  real_T *c1_SetClock;
  c1_PushButton = (real_T *)ssGetInputPortSignal(chartInstance.S, 1);
  c1_SetClock = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,3);
  if(chartInstance.c1_is_Process_Buttons == 14) {
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,18);
    if(CV_TRANSITION_EVAL(18U, (_SFD_CCP_CALL(18,0,((_sfEvent_ ==
          c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(18,1,((chartInstance.
          c1_temporalCounter_i1 >= 45)!=0)) != 0)) != 0U != 0) {
      if(sf_debug_transition_conflict_check_enabled()) {
        unsigned int transitionList[2];
        unsigned int numTransitions=1;
        transitionList[0] = 18;
        sf_debug_transition_conflict_check_begin();
        if((_sfEvent_ == c1_event_next) && (*c1_PushButton >= 0.0)) {
          transitionList[numTransitions] = 19;
          numTransitions++;
        }
        sf_debug_transition_conflict_check_end();
        if(numTransitions>1) {
          _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
        }
      }
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,18);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,3);
      chartInstance.c1_tp_Wait2 = 0U;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,3);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,3);
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,25);
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,25);
      chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
      chartInstance.c1_b_tp_Start = 1U;
      *c1_SetClock = 0.0;
      _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
    } else {
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,19);
      if(CV_TRANSITION_EVAL(19U, (_SFD_CCP_CALL(19,0,((_sfEvent_ ==
            c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(19,1,((*c1_PushButton >=

            0.0)!=0)) != 0)) != 0U != 0) {
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,19);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,3);
        chartInstance.c1_tp_Wait2 = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,3);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,3);
        chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_Hour1;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,0);
        chartInstance.c1_tp_Hour1 = 1U;
        chartInstance.c1_h1 = *c1_PushButton;
        _SFD_DATA_RANGE_CHECK(chartInstance.c1_h1, 1U);
      }
    }
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,3);
}

static void c1_Wait3(void)
{
  real_T *c1_PushButton;
  real_T *c1_SetClock;
  c1_PushButton = (real_T *)ssGetInputPortSignal(chartInstance.S, 1);
  c1_SetClock = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,8);
  if(chartInstance.c1_is_Process_Buttons == 15) {
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,36);
    if(CV_TRANSITION_EVAL(36U, (_SFD_CCP_CALL(36,0,((_sfEvent_ ==
          c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(36,1,((chartInstance.
          c1_temporalCounter_i1 >= 45)!=0)) != 0)) != 0U != 0) {
      if(sf_debug_transition_conflict_check_enabled()) {
        unsigned int transitionList[2];
        unsigned int numTransitions=1;
        transitionList[0] = 36;
        sf_debug_transition_conflict_check_begin();
        if((_sfEvent_ == c1_event_next) && (*c1_PushButton >= 0.0)) {
          transitionList[numTransitions] = 21;
          numTransitions++;
        }
        sf_debug_transition_conflict_check_end();
        if(numTransitions>1) {
          _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
        }
      }
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,36);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,8);
      chartInstance.c1_tp_Wait3 = 0U;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,8);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,8);
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,25);
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,25);
      chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
      chartInstance.c1_b_tp_Start = 1U;
      *c1_SetClock = 0.0;
      _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
    } else {
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,21);
      if(CV_TRANSITION_EVAL(21U, (_SFD_CCP_CALL(21,0,((_sfEvent_ ==
            c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(21,1,((*c1_PushButton >=

            0.0)!=0)) != 0)) != 0U != 0) {
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,21);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,8);
        chartInstance.c1_tp_Wait3 = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,8);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,8);
        chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_Minutes2;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,15);
        chartInstance.c1_tp_Minutes2 = 1U;
        chartInstance.c1_m2 = *c1_PushButton;
        _SFD_DATA_RANGE_CHECK(chartInstance.c1_m2, 15U);
      }
    }
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,8);
}

static void c1_Wait4(void)
{
  real_T *c1_PushButton;
  real_T *c1_Reset;
  real_T *c1_SetClock;
  c1_PushButton = (real_T *)ssGetInputPortSignal(chartInstance.S, 1);
  c1_SetClock = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
  c1_Reset = (real_T *)ssGetOutputPortSignal(chartInstance.S, 3);
  _SFD_CS_CALL(STATE_ENTER_DURING_FUNCTION_TAG,2);
  if(chartInstance.c1_is_Process_Buttons == 16) {
    _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,13);
    if(CV_TRANSITION_EVAL(13U, (_SFD_CCP_CALL(13,0,((_sfEvent_ ==
          c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(13,1,((chartInstance.
          c1_temporalCounter_i1 >= 45)!=0)) != 0)) != 0U != 0) {
      if(sf_debug_transition_conflict_check_enabled()) {
        unsigned int transitionList[2];
        unsigned int numTransitions=1;
        transitionList[0] = 13;
        sf_debug_transition_conflict_check_begin();
        if((_sfEvent_ == c1_event_next) && (*c1_PushButton >= 0.0)) {
          transitionList[numTransitions] = 33;
          numTransitions++;
        }
        sf_debug_transition_conflict_check_end();
        if(numTransitions>1) {
          _SFD_TRANSITION_CONFLICT(&(transitionList[0]),numTransitions);
        }
      }
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,13);
      _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,2);
      chartInstance.c1_tp_Wait4 = 0U;
      _SFD_CS_CALL(STATE_INACTIVE_TAG,2);
      _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,2);
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,25);
      _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,25);
      chartInstance.c1_is_Process_Buttons = (uint8_T)c1_b_IN_Start;
      _SFD_CS_CALL(STATE_ACTIVE_TAG,18);
      chartInstance.c1_b_tp_Start = 1U;
      *c1_SetClock = 0.0;
      _SFD_DATA_RANGE_CHECK(*c1_SetClock, 0U);
    } else {
      _SFD_CT_CALL(TRANSITION_BEFORE_PROCESSING_TAG,33);
      if(CV_TRANSITION_EVAL(33U, (_SFD_CCP_CALL(33,0,((_sfEvent_ ==
            c1_event_next)!=0)) != 0) && (_SFD_CCP_CALL(33,1,((*c1_PushButton >=

            0.0)!=0)) != 0)) != 0U != 0) {
        _SFD_CT_CALL(TRANSITION_ACTIVE_TAG,33);
        _SFD_CS_CALL(STATE_ENTER_EXIT_FUNCTION_TAG,2);
        chartInstance.c1_tp_Wait4 = 0U;
        _SFD_CS_CALL(STATE_INACTIVE_TAG,2);
        _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,2);
        chartInstance.c1_is_Process_Buttons = (uint8_T)c1_IN_Minutes1;
        _SFD_CS_CALL(STATE_ACTIVE_TAG,19);
        chartInstance.c1_tp_Minutes1 = 1U;
        chartInstance.c1_m1 = *c1_PushButton;
        _SFD_DATA_RANGE_CHECK(chartInstance.c1_m1, 11U);
        *c1_Reset = 1.0;
        _SFD_DATA_RANGE_CHECK(*c1_Reset, 14U);
      }
    }
  }
  _SFD_CS_CALL(EXIT_OUT_OF_FUNCTION_TAG,2);
}

static void init_script_number_translation(uint32_T c1_machineNumber, uint32_T
 c1_chartNumber)
{
}

const mxArray
*sf_c1_Stateflow_Heating_Controller_get_eml_resolved_functions_info(void)
{
  const mxArray *c1_nameCaptureInfo = NULL;
  c1_nameCaptureInfo = NULL;
  sf_mex_assign(&c1_nameCaptureInfo, sf_mex_create(NULL, "nameCaptureInfo", 0,
    0U, 1U, 2, 0, 1));
  return c1_nameCaptureInfo;
}

static void init_test_point_addr_map(void)
{
  chartInstance.c1_testPointAddrMap[0] = &chartInstance.c1_m1;
  chartInstance.c1_testPointAddrMap[1] = &chartInstance.c1_m2;
  chartInstance.c1_testPointAddrMap[2] = &chartInstance.c1_h1;
  chartInstance.c1_testPointAddrMap[3] = &chartInstance.c1_h2;
  chartInstance.c1_testPointAddrMap[4] = &chartInstance.c1_d;
  chartInstance.c1_testPointAddrMap[5] = &chartInstance.c1_data;
  chartInstance.c1_testPointAddrMap[6] = &chartInstance.c1_Zone;
  chartInstance.c1_testPointAddrMap[7] = &chartInstance.c1_tp_Interactions;
  chartInstance.c1_testPointAddrMap[8] = &chartInstance.c1_tp_Output;
  chartInstance.c1_testPointAddrMap[9] = &chartInstance.c1_tp_Start;
  chartInstance.c1_testPointAddrMap[10] = &chartInstance.c1_tp_Process_Buttons;
  chartInstance.c1_testPointAddrMap[11] = &chartInstance.c1_tp_AMPM;
  chartInstance.c1_testPointAddrMap[12] = &chartInstance.c1_tp_Hour1;
  chartInstance.c1_testPointAddrMap[13] = &chartInstance.c1_tp_Hour2;
  chartInstance.c1_testPointAddrMap[14] = &chartInstance.c1_tp_Minutes1;
  chartInstance.c1_testPointAddrMap[15] = &chartInstance.c1_tp_Minutes2;
  chartInstance.c1_testPointAddrMap[16] = &chartInstance.c1_tp_Output_Time;
  chartInstance.c1_testPointAddrMap[17] = &chartInstance.c1_tp_SetTemp;
  chartInstance.c1_testPointAddrMap[18] = &chartInstance.c1_tp_SetTime;
  chartInstance.c1_testPointAddrMap[19] = &chartInstance.c1_b_tp_Start;
  chartInstance.c1_testPointAddrMap[20] = &chartInstance.c1_tp_Temperature;
  chartInstance.c1_testPointAddrMap[21] = &chartInstance.c1_tp_Tens1;
  chartInstance.c1_testPointAddrMap[22] = &chartInstance.c1_tp_Tens2;
  chartInstance.c1_testPointAddrMap[23] = &chartInstance.c1_tp_Wait1;
  chartInstance.c1_testPointAddrMap[24] = &chartInstance.c1_tp_Wait2;
  chartInstance.c1_testPointAddrMap[25] = &chartInstance.c1_tp_Wait3;
  chartInstance.c1_testPointAddrMap[26] = &chartInstance.c1_tp_Wait4;
}

static void **get_test_point_address_map(void)
{
  return &chartInstance.c1_testPointAddrMap[0];
}

static rtwCAPI_ModelMappingInfo *get_test_point_mapping_info(void)
{
  return &chartInstance.c1_testPointMappingInfo;
}

static void init_dsm_address_info(void)
{
}

/* SFunction Glue Code */
static void init_test_point_mapping_info(SimStruct *S);
void sf_c1_Stateflow_Heating_Controller_get_check_sum(mxArray *plhs[])
{
  ((real_T *)mxGetPr((plhs[0])))[0] = (real_T)(2140766474U);
  ((real_T *)mxGetPr((plhs[0])))[1] = (real_T)(656349372U);
  ((real_T *)mxGetPr((plhs[0])))[2] = (real_T)(2804449912U);
  ((real_T *)mxGetPr((plhs[0])))[3] = (real_T)(44253329U);
}

mxArray *sf_c1_Stateflow_Heating_Controller_get_autoinheritance_info(void)
{
  const char *autoinheritanceFields[] =
  {"checksum","inputs","parameters","outputs"};
  mxArray *mxAutoinheritanceInfo =
  mxCreateStructMatrix(1,1,4,autoinheritanceFields);
  {
    mxArray *mxChecksum = mxCreateDoubleMatrix(4,1,mxREAL);
    double *pr = mxGetPr(mxChecksum);
    pr[0] = (double)(302525108U);
    pr[1] = (double)(2273728301U);
    pr[2] = (double)(45127197U);
    pr[3] = (double)(573287806U);
    mxSetField(mxAutoinheritanceInfo,0,"checksum",mxChecksum);
  }
  {
    const char *dataFields[] = {"size","type","complexity"};
    mxArray *mxData = mxCreateStructMatrix(1,4,3,dataFields);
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
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(2);
      pr[1] = (double)(1);
      mxSetField(mxData,3,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(9));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(1));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,3,"type",mxType);
    }
    mxSetField(mxData,3,"complexity",mxCreateDoubleScalar(0));
    mxSetField(mxAutoinheritanceInfo,0,"inputs",mxData);
  }
  {
    mxSetField(mxAutoinheritanceInfo,0,"parameters",mxCreateDoubleMatrix(0,0,mxREAL));
  }
  {
    const char *dataFields[] = {"size","type","complexity"};
    mxArray *mxData = mxCreateStructMatrix(1,5,3,dataFields);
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
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(2);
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
      pr[0] = (double)(2);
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
    mxSetField(mxAutoinheritanceInfo,0,"outputs",mxData);
  }
  return(mxAutoinheritanceInfo);
}

static void chart_debug_initialization(SimStruct *S, unsigned int
 fullDebuggerInitialization)
{
  if(ssIsFirstInitCond(S) && fullDebuggerInitialization==1) {
    /* do this only if simulation is starting */
    if(!sim_mode_is_rtw_gen(S)) {
      {
        unsigned int chartAlreadyPresent;
        chartAlreadyPresent =
          sf_debug_initialize_chart(_Stateflow_Heating_ControllerMachineNumber_,
         1,
         20,
         39,
         16,
         5,
         0,
         0,
         0,
         0,
         &(chartInstance.chartNumber),
         &(chartInstance.instanceNumber),
         ssGetPath(S),
         (void *)S);
        if(chartAlreadyPresent==0) {
          /* this is the first instance */
          init_script_number_translation(_Stateflow_Heating_ControllerMachineNumber_,chartInstance.chartNumber);
          sf_debug_set_chart_disable_implicit_casting(_Stateflow_Heating_ControllerMachineNumber_,chartInstance.chartNumber,1);
          sf_debug_set_chart_event_thresholds(_Stateflow_Heating_ControllerMachineNumber_,
           chartInstance.chartNumber,
           5,
           5,
           5);

          _SFD_SET_DATA_PROPS(0,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"SetClock",0,NULL);
          _SFD_SET_DATA_PROPS(2,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Time",0,NULL);
          _SFD_SET_DATA_PROPS(14,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Reset",0,NULL);
          {
            unsigned int dimVector[1];
            dimVector[0]= 2;
            _SFD_SET_DATA_PROPS(13,2,0,1,SF_DOUBLE,1,&(dimVector[0]),0,0,0,0.0,1.0,0,"SetTemps",0,NULL);
          }
          _SFD_SET_DATA_PROPS(7,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Setting",0,NULL);
          _SFD_SET_DATA_PROPS(5,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"PushButton",0,NULL);
          _SFD_SET_DATA_PROPS(9,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Enter",0,NULL);
          {
            unsigned int dimVector[1];
            dimVector[0]= 2;
            _SFD_SET_DATA_PROPS(4,1,1,0,SF_SINGLE,1,&(dimVector[0]),0,0,0,0.0,1.0,0,"MeasuredTemps",0,NULL);
          }
          {
            unsigned int dimVector[1];
            dimVector[0]= 2;
            _SFD_SET_DATA_PROPS(3,2,0,1,SF_DOUBLE,1,&(dimVector[0]),0,0,0,0.0,1.0,0,"Command",0,NULL);
          }
          _SFD_SET_DATA_PROPS(11,0,0,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"m1",0,NULL);
          _SFD_SET_DATA_PROPS(15,0,0,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"m2",0,NULL);
          _SFD_SET_DATA_PROPS(1,0,0,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"h1",0,NULL);
          _SFD_SET_DATA_PROPS(10,0,0,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"h2",0,NULL);
          _SFD_SET_DATA_PROPS(12,0,0,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"d",0,NULL);
          _SFD_SET_DATA_PROPS(6,0,0,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"data",0,NULL);
          _SFD_SET_DATA_PROPS(8,0,0,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Zone",0,NULL);
          _SFD_EVENT_SCOPE(4,1);
          _SFD_EVENT_SCOPE(0,0);
          _SFD_EVENT_SCOPE(1,0);
          _SFD_EVENT_SCOPE(3,1);
          _SFD_EVENT_SCOPE(2,0);
          _SFD_STATE_INFO(17,0,1);
          _SFD_STATE_INFO(13,0,0);
          _SFD_STATE_INFO(1,0,0);
          _SFD_STATE_INFO(5,0,1);
          _SFD_STATE_INFO(7,0,0);
          _SFD_STATE_INFO(0,0,0);
          _SFD_STATE_INFO(4,0,0);
          _SFD_STATE_INFO(19,0,0);
          _SFD_STATE_INFO(15,0,0);
          _SFD_STATE_INFO(16,0,0);
          _SFD_STATE_INFO(6,0,0);
          _SFD_STATE_INFO(9,0,0);
          _SFD_STATE_INFO(18,0,0);
          _SFD_STATE_INFO(11,0,0);
          _SFD_STATE_INFO(14,0,0);
          _SFD_STATE_INFO(10,0,0);
          _SFD_STATE_INFO(12,0,0);
          _SFD_STATE_INFO(3,0,0);
          _SFD_STATE_INFO(8,0,0);
          _SFD_STATE_INFO(2,0,0);
          _SFD_CH_SUBSTATE_COUNT(2);
          _SFD_CH_SUBSTATE_DECOMP(1);
          _SFD_CH_SUBSTATE_INDEX(0,17);
          _SFD_CH_SUBSTATE_INDEX(1,5);
          _SFD_ST_SUBSTATE_COUNT(17,2);
          _SFD_ST_SUBSTATE_INDEX(17,0,13);
          _SFD_ST_SUBSTATE_INDEX(17,1,1);
          _SFD_ST_SUBSTATE_COUNT(13,0);
          _SFD_ST_SUBSTATE_COUNT(1,0);
          _SFD_ST_SUBSTATE_COUNT(5,16);
          _SFD_ST_SUBSTATE_INDEX(5,0,7);
          _SFD_ST_SUBSTATE_INDEX(5,1,0);
          _SFD_ST_SUBSTATE_INDEX(5,2,4);
          _SFD_ST_SUBSTATE_INDEX(5,3,19);
          _SFD_ST_SUBSTATE_INDEX(5,4,15);
          _SFD_ST_SUBSTATE_INDEX(5,5,16);
          _SFD_ST_SUBSTATE_INDEX(5,6,6);
          _SFD_ST_SUBSTATE_INDEX(5,7,9);
          _SFD_ST_SUBSTATE_INDEX(5,8,18);
          _SFD_ST_SUBSTATE_INDEX(5,9,11);
          _SFD_ST_SUBSTATE_INDEX(5,10,14);
          _SFD_ST_SUBSTATE_INDEX(5,11,10);
          _SFD_ST_SUBSTATE_INDEX(5,12,12);
          _SFD_ST_SUBSTATE_INDEX(5,13,3);
          _SFD_ST_SUBSTATE_INDEX(5,14,8);
          _SFD_ST_SUBSTATE_INDEX(5,15,2);
          _SFD_ST_SUBSTATE_COUNT(7,0);
          _SFD_ST_SUBSTATE_COUNT(0,0);
          _SFD_ST_SUBSTATE_COUNT(4,0);
          _SFD_ST_SUBSTATE_COUNT(19,0);
          _SFD_ST_SUBSTATE_COUNT(15,0);
          _SFD_ST_SUBSTATE_COUNT(16,0);
          _SFD_ST_SUBSTATE_COUNT(6,0);
          _SFD_ST_SUBSTATE_COUNT(9,0);
          _SFD_ST_SUBSTATE_COUNT(18,0);
          _SFD_ST_SUBSTATE_COUNT(11,0);
          _SFD_ST_SUBSTATE_COUNT(14,0);
          _SFD_ST_SUBSTATE_COUNT(10,0);
          _SFD_ST_SUBSTATE_COUNT(12,0);
          _SFD_ST_SUBSTATE_COUNT(3,0);
          _SFD_ST_SUBSTATE_COUNT(8,0);
          _SFD_ST_SUBSTATE_COUNT(2,0);
        }
        _SFD_CV_INIT_CHART(2,0,0,0);
        {
          _SFD_CV_INIT_STATE(17,2,1,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(13,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(1,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(5,16,1,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(7,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(0,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(4,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(19,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(15,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(16,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(6,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(9,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(18,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(11,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(14,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(10,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(12,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(3,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(8,0,0,0,0,0,NULL,NULL);
        }
        {
          _SFD_CV_INIT_STATE(2,0,0,0,0,0,NULL,NULL);
        }

        _SFD_CV_INIT_TRANS(20,0,NULL,NULL,0,NULL);

        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,21};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(33,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        _SFD_CV_INIT_TRANS(4,0,NULL,NULL,0,NULL);

        {
          static unsigned int sStartGuardMap[] = {0,5};
          static unsigned int sEndGuardMap[] = {3,17};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(32,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,5};
          static unsigned int sEndGuardMap[] = {3,15};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(26,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,5};
          static unsigned int sEndGuardMap[] = {3,15};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(27,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,22};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(17,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,16};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(5,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,5};
          static unsigned int sEndGuardMap[] = {3,20};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(29,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        _SFD_CV_INIT_TRANS(25,0,NULL,NULL,0,NULL);

        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,21};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(21,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        _SFD_CV_INIT_TRANS(10,0,NULL,NULL,0,NULL);

        {
          static unsigned int sStartGuardMap[] = {0};
          static unsigned int sEndGuardMap[] = {4};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(3,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0};
          static unsigned int sEndGuardMap[] = {11};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(37,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,5};
          static unsigned int sEndGuardMap[] = {3,20};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(22,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,20};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(0,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,16};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(12,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,16};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(28,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {10};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(6,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {10};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(23,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {10};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(9,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        _SFD_CV_INIT_TRANS(24,0,NULL,NULL,0,NULL);

        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {12};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(14,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,22};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(1,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0};
          static unsigned int sEndGuardMap[] = {4};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(34,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0};
          static unsigned int sEndGuardMap[] = {11};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(15,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,20};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(19,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,22};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(2,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,22};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(8,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0};
          static unsigned int sEndGuardMap[] = {3};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(7,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {0};
          static unsigned int sEndGuardMap[] = {3};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(31,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        _SFD_CV_INIT_TRANS(30,0,NULL,NULL,0,NULL);

        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,14};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(35,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {10};
          static int sPostFixPredicateTree[] = {0};
          _SFD_CV_INIT_TRANS(11,1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),1,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {9,0};
          static unsigned int sEndGuardMap[] = {13,14};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(16,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {9,0};
          static unsigned int sEndGuardMap[] = {13,14};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(18,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {9,0};
          static unsigned int sEndGuardMap[] = {13,14};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(36,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {9,0};
          static unsigned int sEndGuardMap[] = {13,14};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(13,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        {
          static unsigned int sStartGuardMap[] = {9,0};
          static unsigned int sEndGuardMap[] = {13,14};
          static int sPostFixPredicateTree[] = {0,1,-3};
          _SFD_CV_INIT_TRANS(38,2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),3,&(sPostFixPredicateTree[0]));
        }
        _SFD_TRANS_COV_WTS(20,0,0,0,0);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(20,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(33,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,21};
          _SFD_TRANS_COV_MAPS(33,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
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
        _SFD_TRANS_COV_WTS(32,0,2,0,1);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,5};
          static unsigned int sEndGuardMap[] = {3,17};
          _SFD_TRANS_COV_MAPS(32,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(26,0,2,0,1);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,5};
          static unsigned int sEndGuardMap[] = {3,15};
          _SFD_TRANS_COV_MAPS(26,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(27,0,2,0,1);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,5};
          static unsigned int sEndGuardMap[] = {3,15};
          _SFD_TRANS_COV_MAPS(27,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(17,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,22};
          _SFD_TRANS_COV_MAPS(17,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(5,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,16};
          _SFD_TRANS_COV_MAPS(5,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(29,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,5};
          static unsigned int sEndGuardMap[] = {3,20};
          _SFD_TRANS_COV_MAPS(29,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(25,0,0,0,0);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(25,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(21,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,21};
          _SFD_TRANS_COV_MAPS(21,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(10,0,0,0,0);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(10,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(3,0,1,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0};
          static unsigned int sEndGuardMap[] = {4};
          _SFD_TRANS_COV_MAPS(3,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(37,0,1,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0};
          static unsigned int sEndGuardMap[] = {11};
          _SFD_TRANS_COV_MAPS(37,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(22,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,5};
          static unsigned int sEndGuardMap[] = {3,20};
          _SFD_TRANS_COV_MAPS(22,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(0,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,20};
          _SFD_TRANS_COV_MAPS(0,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(12,0,2,0,1);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,16};
          _SFD_TRANS_COV_MAPS(12,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(28,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,16};
          _SFD_TRANS_COV_MAPS(28,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(6,0,1,0,1);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {10};
          _SFD_TRANS_COV_MAPS(6,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(23,0,1,0,1);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {10};
          _SFD_TRANS_COV_MAPS(23,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(9,0,1,0,2);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {10};
          _SFD_TRANS_COV_MAPS(9,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           2,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(24,0,0,0,2);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(24,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL,
           2,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(14,0,1,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {12};
          _SFD_TRANS_COV_MAPS(14,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(1,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,22};
          _SFD_TRANS_COV_MAPS(1,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(34,0,1,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0};
          static unsigned int sEndGuardMap[] = {4};
          _SFD_TRANS_COV_MAPS(34,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(15,0,1,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0};
          static unsigned int sEndGuardMap[] = {11};
          _SFD_TRANS_COV_MAPS(15,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(19,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,20};
          _SFD_TRANS_COV_MAPS(19,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(2,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,22};
          _SFD_TRANS_COV_MAPS(2,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(8,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,22};
          _SFD_TRANS_COV_MAPS(8,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(7,0,1,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0};
          static unsigned int sEndGuardMap[] = {3};
          _SFD_TRANS_COV_MAPS(7,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(31,0,1,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0};
          static unsigned int sEndGuardMap[] = {3};
          _SFD_TRANS_COV_MAPS(31,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(30,0,0,0,1);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(30,
           0,NULL,NULL,
           0,NULL,NULL,
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(35,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {0,6};
          static unsigned int sEndGuardMap[] = {4,14};
          _SFD_TRANS_COV_MAPS(35,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(11,0,1,0,1);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {1};
          static unsigned int sEndGuardMap[] = {10};
          _SFD_TRANS_COV_MAPS(11,
           0,NULL,NULL,
           1,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(16,0,2,0,1);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {9,0};
          static unsigned int sEndGuardMap[] = {13,14};
          _SFD_TRANS_COV_MAPS(16,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           1,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(18,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {9,0};
          static unsigned int sEndGuardMap[] = {13,14};
          _SFD_TRANS_COV_MAPS(18,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(36,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {9,0};
          static unsigned int sEndGuardMap[] = {13,14};
          _SFD_TRANS_COV_MAPS(36,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(13,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {9,0};
          static unsigned int sEndGuardMap[] = {13,14};
          _SFD_TRANS_COV_MAPS(13,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }
        _SFD_TRANS_COV_WTS(38,0,2,0,0);
        if(chartAlreadyPresent==0)
        {
          static unsigned int sStartGuardMap[] = {9,0};
          static unsigned int sEndGuardMap[] = {13,14};
          _SFD_TRANS_COV_MAPS(38,
           0,NULL,NULL,
           2,&(sStartGuardMap[0]),&(sEndGuardMap[0]),
           0,NULL,NULL,
           0,NULL,NULL);
        }

        {
          real_T *c1_SetClock;
          real_T *c1_Time;
          real_T *c1_Reset;
          real_T (*c1_SetTemps)[2];
          real_T *c1_Setting;
          real_T *c1_PushButton;
          real_T *c1_Enter;
          real32_T (*c1_MeasuredTemps)[2];
          real_T (*c1_Command)[2];
          c1_MeasuredTemps = (real32_T
            (*)[2])ssGetInputPortSignal(chartInstance.S, 3);
          c1_Time = (real_T *)ssGetOutputPortSignal(chartInstance.S, 2);
          c1_PushButton = (real_T *)ssGetInputPortSignal(chartInstance.S, 1);
          c1_Setting = (real_T *)ssGetInputPortSignal(chartInstance.S, 0);
          c1_Enter = (real_T *)ssGetInputPortSignal(chartInstance.S, 2);
          c1_SetClock = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
          c1_SetTemps = (real_T (*)[2])ssGetOutputPortSignal(chartInstance.S, 4);
          c1_Command = (real_T (*)[2])ssGetOutputPortSignal(chartInstance.S, 5);
          c1_Reset = (real_T *)ssGetOutputPortSignal(chartInstance.S, 3);
          _SFD_SET_DATA_VALUE_PTR(0U, c1_SetClock);
          _SFD_SET_DATA_VALUE_PTR(2U, c1_Time);
          _SFD_SET_DATA_VALUE_PTR(14U, c1_Reset);
          _SFD_SET_DATA_VALUE_PTR(13U, c1_SetTemps);
          _SFD_SET_DATA_VALUE_PTR(7U, c1_Setting);
          _SFD_SET_DATA_VALUE_PTR(5U, c1_PushButton);
          _SFD_SET_DATA_VALUE_PTR(9U, c1_Enter);
          _SFD_SET_DATA_VALUE_PTR(4U, c1_MeasuredTemps);
          _SFD_SET_DATA_VALUE_PTR(3U, c1_Command);
          _SFD_SET_DATA_VALUE_PTR(11U, &chartInstance.c1_m1);
          _SFD_SET_DATA_VALUE_PTR(15U, &chartInstance.c1_m2);
          _SFD_SET_DATA_VALUE_PTR(1U, &chartInstance.c1_h1);
          _SFD_SET_DATA_VALUE_PTR(10U, &chartInstance.c1_h2);
          _SFD_SET_DATA_VALUE_PTR(12U, &chartInstance.c1_d);
          _SFD_SET_DATA_VALUE_PTR(6U, &chartInstance.c1_data);
          _SFD_SET_DATA_VALUE_PTR(8U, &chartInstance.c1_Zone);
        }
      }
    }
  } else {
    sf_debug_reset_current_state_configuration(_Stateflow_Heating_ControllerMachineNumber_,chartInstance.chartNumber,chartInstance.instanceNumber);
  }
}

static void sf_opaque_initialize_c1_Stateflow_Heating_Controller(void
 *chartInstanceVar)
{
  chart_debug_initialization(chartInstance.S,0);
  initialize_params_c1_Stateflow_Heating_Controller();
  initialize_c1_Stateflow_Heating_Controller();
}

static void sf_opaque_enable_c1_Stateflow_Heating_Controller(void
 *chartInstanceVar)
{
  enable_c1_Stateflow_Heating_Controller();
}

static void sf_opaque_disable_c1_Stateflow_Heating_Controller(void
 *chartInstanceVar)
{
  disable_c1_Stateflow_Heating_Controller();
}

static void sf_opaque_gateway_c1_Stateflow_Heating_Controller(void
 *chartInstanceVar)
{
  sf_c1_Stateflow_Heating_Controller();
}

static void sf_opaque_terminate_c1_Stateflow_Heating_Controller(void
 *chartInstanceVar)
{
  if (sim_mode_is_rtw_gen(chartInstance.S) ||
   sim_mode_is_external(chartInstance.S)) {
    sf_clear_rtw_identifier(chartInstance.S);
  }
  finalize_c1_Stateflow_Heating_Controller();
}

extern unsigned int sf_machine_global_initializer_called(void);
static void mdlProcessParameters_c1_Stateflow_Heating_Controller(SimStruct *S)
{
  int i;
  for(i=0;i<ssGetNumRunTimeParams(S);i++) {
    if(ssGetSFcnParamTunable(S,i)) {
      ssUpdateDlgParamAsRunTimeParam(S,i);
    }
  }
  if(sf_machine_global_initializer_called()) {
    initialize_params_c1_Stateflow_Heating_Controller();
  }
}

static void mdlSetWorkWidths_c1_Stateflow_Heating_Controller(SimStruct *S)
{
  if(sim_mode_is_rtw_gen(S) || sim_mode_is_external(S)) {
    int_T chartIsInlinable =
      (int_T)sf_is_chart_inlinable("Stateflow_Heating_Controller",1);
    ssSetStateflowIsInlinable(S,chartIsInlinable);
    ssSetEnableFcnIsTrivial(S,1);
    ssSetDisableFcnIsTrivial(S,1);
    ssSetNotMultipleInlinable(S,sf_rtw_info_uint_prop("Stateflow_Heating_Controller",1,"gatewayCannotBeInlinedMultipleTimes"));
    if(chartIsInlinable) {
      ssSetInputPortOptimOpts(S, 0, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 1, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 2, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 3, SS_REUSABLE_AND_LOCAL);
      sf_mark_chart_expressionable_inputs(S,"Stateflow_Heating_Controller",1,4);
      sf_mark_chart_reusable_outputs(S,"Stateflow_Heating_Controller",1,5);
    }
    ssSetInputPortOptimOpts(S, 4, SS_REUSABLE_AND_LOCAL);
    sf_set_rtw_dwork_info(S,"Stateflow_Heating_Controller",1);
    ssSetHasSubFunctions(S,!(chartIsInlinable));
    ssSetOptions(S,ssGetOptions(S)|SS_OPTION_WORKS_WITH_CODE_REUSE);
  }

  ssSetChecksum0(S,(660231107U));
  ssSetChecksum1(S,(1463397672U));
  ssSetChecksum2(S,(2424460669U));
  ssSetChecksum3(S,(4180203060U));

  ssSetmdlDerivatives(S, NULL);

  ssSetExplicitFCSSCtrl(S,1);
}

static void mdlRTW_c1_Stateflow_Heating_Controller(SimStruct *S)
{
  if(sim_mode_is_rtw_gen(S)) {
    sf_write_symbol_mapping(S, "Stateflow_Heating_Controller", 1);
    ssWriteRTWStrParam(S, "StateflowChartType", "Stateflow");
  }
}

static void mdlStart_c1_Stateflow_Heating_Controller(SimStruct *S)
{
  chartInstance.chartInfo.chartInstance = NULL;
  chartInstance.chartInfo.isEMLChart = 0;
  chartInstance.chartInfo.chartInitialized = 0;
  chartInstance.chartInfo.sFunctionGateway =
    sf_opaque_gateway_c1_Stateflow_Heating_Controller;
  chartInstance.chartInfo.initializeChart =
    sf_opaque_initialize_c1_Stateflow_Heating_Controller;
  chartInstance.chartInfo.terminateChart =
    sf_opaque_terminate_c1_Stateflow_Heating_Controller;
  chartInstance.chartInfo.enableChart =
    sf_opaque_enable_c1_Stateflow_Heating_Controller;
  chartInstance.chartInfo.disableChart =
    sf_opaque_disable_c1_Stateflow_Heating_Controller;
  chartInstance.chartInfo.zeroCrossings = NULL;
  chartInstance.chartInfo.outputs = NULL;
  chartInstance.chartInfo.derivatives = NULL;
  chartInstance.chartInfo.mdlRTW = mdlRTW_c1_Stateflow_Heating_Controller;
  chartInstance.chartInfo.mdlStart = mdlStart_c1_Stateflow_Heating_Controller;
  chartInstance.chartInfo.mdlSetWorkWidths =
    mdlSetWorkWidths_c1_Stateflow_Heating_Controller;
  chartInstance.chartInfo.extModeExec = NULL;
  chartInstance.chartInfo.restoreLastMajorStepConfiguration = NULL;
  chartInstance.chartInfo.restoreBeforeLastMajorStepConfiguration = NULL;
  chartInstance.chartInfo.storeCurrentConfiguration = NULL;
  chartInstance.S = S;
  ssSetUserData(S,(void *)(&(chartInstance.chartInfo))); /* register the chart instance with simstruct */

  if(!sim_mode_is_rtw_gen(S)) {
    init_test_point_mapping_info(S);
    init_dsm_address_info();
  }
  chart_debug_initialization(S,1);
}

void c1_Stateflow_Heating_Controller_method_dispatcher(SimStruct *S, int_T
 method, void *data)
{
  switch (method) {
   case SS_CALL_MDL_START:
    mdlStart_c1_Stateflow_Heating_Controller(S);
    break;
   case SS_CALL_MDL_SET_WORK_WIDTHS:
    mdlSetWorkWidths_c1_Stateflow_Heating_Controller(S);
    break;
   case SS_CALL_MDL_PROCESS_PARAMETERS:
    mdlProcessParameters_c1_Stateflow_Heating_Controller(S);
    break;
   default:
    /* Unhandled method */
    sf_mex_error_message("Stateflow Internal Error:\n"
     "Error calling c1_Stateflow_Heating_Controller_method_dispatcher.\n"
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
  {0, 0,"StateflowChart/m1", "m1", 0, 0, 0, 0, 0},
  {1, 0,"StateflowChart/m2", "m2", 0, 0, 0, 0, 0},
  {2, 0,"StateflowChart/h1", "h1", 0, 0, 0, 0, 0},
  {3, 0,"StateflowChart/h2", "h2", 0, 0, 0, 0, 0},
  {4, 0,"StateflowChart/d", "d", 0, 0, 0, 0, 0},
  {5, 0,"StateflowChart/data", "data", 0, 0, 0, 0, 0},
  {6, 0,"StateflowChart/Zone", "Zone", 0, 0, 0, 0, 0},
  {7, 0, "StateflowChart/Interactions", "Interactions", 0, 1, 0, 0, 0},
  {8, 0, "StateflowChart/Interactions.Output", "Output", 0, 1, 0, 0, 0},
  {9, 0, "StateflowChart/Interactions.Start", "Start", 0, 1, 0, 0, 0},
  {10, 0, "StateflowChart/Process_Buttons", "Process_Buttons", 0, 1, 0, 0, 0},
  {11, 0, "StateflowChart/Process_Buttons.AMPM", "AMPM", 0, 1, 0, 0, 0},
  {12, 0, "StateflowChart/Process_Buttons.Hour1", "Hour1", 0, 1, 0, 0, 0},
  {13, 0, "StateflowChart/Process_Buttons.Hour2", "Hour2", 0, 1, 0, 0, 0},
  {14, 0, "StateflowChart/Process_Buttons.Minutes1", "Minutes1", 0, 1, 0, 0, 0},
  {15, 0, "StateflowChart/Process_Buttons.Minutes2", "Minutes2", 0, 1, 0, 0, 0},
  {16, 0, "StateflowChart/Process_Buttons.Output_Time", "Output_Time", 0, 1, 0,
    0, 0},
  {17, 0, "StateflowChart/Process_Buttons.SetTemp", "SetTemp", 0, 1, 0, 0, 0},
  {18, 0, "StateflowChart/Process_Buttons.SetTime", "SetTime", 0, 1, 0, 0, 0},
  {19, 0, "StateflowChart/Process_Buttons.Start", "Start", 0, 1, 0, 0, 0},
  {20, 0, "StateflowChart/Process_Buttons.Temperature", "Temperature", 0, 1, 0,
    0, 0},
  {21, 0, "StateflowChart/Process_Buttons.Tens1", "Tens1", 0, 1, 0, 0, 0},
  {22, 0, "StateflowChart/Process_Buttons.Tens2", "Tens2", 0, 1, 0, 0, 0},
  {23, 0, "StateflowChart/Process_Buttons.Wait1", "Wait1", 0, 1, 0, 0, 0},
  {24, 0, "StateflowChart/Process_Buttons.Wait2", "Wait2", 0, 1, 0, 0, 0},
  {25, 0, "StateflowChart/Process_Buttons.Wait3", "Wait3", 0, 1, 0, 0, 0},
  {26, 0, "StateflowChart/Process_Buttons.Wait4", "Wait4", 0, 1, 0, 0, 0}};

static rtwCAPI_ModelMappingStaticInfo testPointMappingStaticInfo = {
  /* block signal monitoring */
  {
    testPointSignals,                   /* Block signals Array  */
    27                                  /* Num Block IO signals */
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

  init_test_point_addr_map();
  testPointMappingInfo = get_test_point_mapping_info();
  testPointAddrMap = get_test_point_address_map();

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

