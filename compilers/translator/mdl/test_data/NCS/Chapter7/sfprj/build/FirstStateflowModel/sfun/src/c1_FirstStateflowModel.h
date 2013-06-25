#ifndef __c1_FirstStateflowModel_h__
#define __c1_FirstStateflowModel_h__

/* Include files */
#include "sfc_sf.h"
#include "sfc_mex.h"
#include "rtw_capi.h"
#include "rtw_modelmap.h"

/* Type Definitions */

typedef struct {
  SimStruct *S;
  void *c1_testPointAddrMap[2];
  uint32_T chartNumber;
  uint32_T instanceNumber;
  uint8_T c1_is_active_c1_FirstStateflowModel;
  uint8_T c1_is_c1_FirstStateflowModel;
  uint8_T c1_tp_Off;
  uint8_T c1_tp_On;
  ChartInfoStruct chartInfo;
  rtwCAPI_ModelMappingInfo c1_testPointMappingInfo;
} SFc1_FirstStateflowModelInstanceStruct;

/* Named Constants */

/* Variable Declarations */

/* Variable Definitions */

/* Function Declarations */
const mxArray *sf_c1_FirstStateflowModel_get_eml_resolved_functions_info(void);

/* Function Definitions */

extern void sf_c1_FirstStateflowModel_get_check_sum(mxArray *plhs[]);
extern void c1_FirstStateflowModel_method_dispatcher(SimStruct *S, int_T method,
 void *data);

#endif

