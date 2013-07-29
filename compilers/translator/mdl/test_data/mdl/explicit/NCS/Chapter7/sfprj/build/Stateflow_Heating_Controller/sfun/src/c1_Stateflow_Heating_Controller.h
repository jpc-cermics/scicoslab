#ifndef __c1_Stateflow_Heating_Controller_h__
#define __c1_Stateflow_Heating_Controller_h__

/* Include files */
#include "sfc_sf.h"
#include "sfc_mex.h"
#include "rtw_capi.h"
#include "rtw_modelmap.h"

/* Type Definitions */

typedef struct {
  real_T c1_Zone;
  real_T c1_d;
  real_T c1_data;
  real_T c1_h1;
  real_T c1_h2;
  real_T c1_m1;
  real_T c1_m2;
  SimStruct *S;
  void *c1_testPointAddrMap[27];
  uint32_T chartNumber;
  uint32_T instanceNumber;
  uint8_T c1_b_tp_Start;
  uint8_T c1_is_Interactions;
  uint8_T c1_is_Process_Buttons;
  uint8_T c1_is_active_Interactions;
  uint8_T c1_is_active_Process_Buttons;
  uint8_T c1_is_active_c1_Stateflow_Heating_Controller;
  uint8_T c1_temporalCounter_i1;
  uint8_T c1_tp_AMPM;
  uint8_T c1_tp_Hour1;
  uint8_T c1_tp_Hour2;
  uint8_T c1_tp_Interactions;
  uint8_T c1_tp_Minutes1;
  uint8_T c1_tp_Minutes2;
  uint8_T c1_tp_Output;
  uint8_T c1_tp_Output_Time;
  uint8_T c1_tp_Process_Buttons;
  uint8_T c1_tp_SetTemp;
  uint8_T c1_tp_SetTime;
  uint8_T c1_tp_Start;
  uint8_T c1_tp_Temperature;
  uint8_T c1_tp_Tens1;
  uint8_T c1_tp_Tens2;
  uint8_T c1_tp_Wait1;
  uint8_T c1_tp_Wait2;
  uint8_T c1_tp_Wait3;
  uint8_T c1_tp_Wait4;
  ChartInfoStruct chartInfo;
  rtwCAPI_ModelMappingInfo c1_testPointMappingInfo;
} SFc1_Stateflow_Heating_ControllerInstanceStruct;

/* Named Constants */

/* Variable Declarations */

/* Variable Definitions */

/* Function Declarations */
const mxArray
*sf_c1_Stateflow_Heating_Controller_get_eml_resolved_functions_info(void);

/* Function Definitions */

extern void sf_c1_Stateflow_Heating_Controller_get_check_sum(mxArray *plhs[]);
extern void c1_Stateflow_Heating_Controller_method_dispatcher(SimStruct *S,
 int_T method, void *data);

#endif

