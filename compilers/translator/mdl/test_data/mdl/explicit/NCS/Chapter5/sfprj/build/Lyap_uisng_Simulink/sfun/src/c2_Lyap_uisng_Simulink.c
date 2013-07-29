/* Include files */
#include "Lyap_uisng_Simulink_sfun.h"
#include "c2_Lyap_uisng_Simulink.h"
#define CHARTINSTANCE_CHARTNUMBER       (chartInstance.chartNumber)
#define CHARTINSTANCE_INSTANCENUMBER    (chartInstance.instanceNumber)
#include "Lyap_uisng_Simulink_sfun_debug_macros.h"

/* Type Definitions */

/* Named Constants */
#define c2_IN_NO_ACTIVE_CHILD           (0)

/* Variable Declarations */

/* Variable Definitions */
static SFc2_Lyap_uisng_SimulinkInstanceStruct chartInstance;

/* Function Declarations */
static void initialize_c2_Lyap_uisng_Simulink(void);
static void initialize_params_c2_Lyap_uisng_Simulink(void);
static void enable_c2_Lyap_uisng_Simulink(void);
static void disable_c2_Lyap_uisng_Simulink(void);
static void finalize_c2_Lyap_uisng_Simulink(void);
static void sf_c2_Lyap_uisng_Simulink(void);
static void init_script_number_translation(uint32_T c2_machineNumber, uint32_T
 c2_chartNumber);
static const mxArray *c2_sf_marshall(void *c2_chartInstance, void *c2_u);
static const mxArray *c2_b_sf_marshall(void *c2_chartInstance, void *c2_u);
static const mxArray *c2_c_sf_marshall(void *c2_chartInstance, void *c2_u);
static void c2_info_helper(c2_ResolvedFunctionInfo c2_info[53]);
static void init_dsm_address_info(void);

/* Function Definitions */
static void initialize_c2_Lyap_uisng_Simulink(void)
{
  _sfTime_ = (real_T)ssGetT(chartInstance.S);
  chartInstance.c2_is_active_c2_Lyap_uisng_Simulink = 0U;
}

static void initialize_params_c2_Lyap_uisng_Simulink(void)
{
}

static void enable_c2_Lyap_uisng_Simulink(void)
{
}

static void disable_c2_Lyap_uisng_Simulink(void)
{
}

static void finalize_c2_Lyap_uisng_Simulink(void)
{
}

static void sf_c2_Lyap_uisng_Simulink(void)
{
  int32_T c2_i0;
  int32_T c2_i1;
  uint8_T c2_previousEvent;
  int32_T c2_i2;
  int32_T c2_i3;
  real_T c2_Pdot[4];
  real_T c2_trP;
  real_T c2_stop;
  int32_T c2_i4;
  int32_T c2_i5;
  real_T c2_a[4];
  real_T c2_x;
  real_T c2_b_x;
  real_T c2_r;
  real_T *c2_b_stop;
  real_T (*c2_b_Pdot)[4];
  c2_b_stop = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
  c2_b_Pdot = (real_T (*)[4])ssGetInputPortSignal(chartInstance.S, 0);
  _sfTime_ = (real_T)ssGetT(chartInstance.S);
  for(c2_i0 = 0; c2_i0 < 2; c2_i0 = c2_i0 + 1) {
    for(c2_i1 = 0; c2_i1 < 2; c2_i1 = c2_i1 + 1) {
      _SFD_DATA_RANGE_CHECK((*c2_b_Pdot)[c2_i1 + 2 * c2_i0], 0U);
    }
  }
  _SFD_DATA_RANGE_CHECK(*c2_b_stop, 1U);
  c2_previousEvent = _sfEvent_;
  _sfEvent_ = CALL_EVENT;
  _SFD_CC_CALL(CHART_ENTER_DURING_FUNCTION_TAG,0);
  for(c2_i2 = 0; c2_i2 < 2; c2_i2 = c2_i2 + 1) {
    for(c2_i3 = 0; c2_i3 < 2; c2_i3 = c2_i3 + 1) {
      c2_Pdot[c2_i3 + 2 * c2_i2] = (*c2_b_Pdot)[c2_i3 + 2 * c2_i2];
    }
  }
  sf_debug_symbol_scope_push(3U, 0U);
  sf_debug_symbol_scope_add("trP", &c2_trP, c2_c_sf_marshall);
  sf_debug_symbol_scope_add("stop", &c2_stop, c2_b_sf_marshall);
  sf_debug_symbol_scope_add("Pdot", &c2_Pdot, c2_sf_marshall);
  CV_EML_FCN(0, 0);
  /*  This block supports the Embedded MATLAB subset. */
  /*  See the help menu for details.  */
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,5);
  c2_stop = 0.0;
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,6);
  for(c2_i4 = 0; c2_i4 < 2; c2_i4 = c2_i4 + 1) {
    for(c2_i5 = 0; c2_i5 < 2; c2_i5 = c2_i5 + 1) {
      c2_a[c2_i5 + 2 * c2_i4] = c2_Pdot[c2_i5 + 2 * c2_i4];
    }
  }
  c2_x = c2_a[0];
  c2_trP = c2_x;
  c2_b_x = c2_a[3];
  c2_r = c2_b_x;
  c2_trP = c2_trP + c2_r;
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,7);
  if(CV_EML_IF(0, 0, c2_trP < 1.0E-006)) {
    _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,8);
    c2_stop = 1.0;
  }
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,-8);
  sf_debug_symbol_scope_pop();
  *c2_b_stop = c2_stop;
  _SFD_CC_CALL(EXIT_OUT_OF_FUNCTION_TAG,0);
  _sfEvent_ = c2_previousEvent;
  sf_debug_check_for_state_inconsistency(_Lyap_uisng_SimulinkMachineNumber_,
   chartInstance.chartNumber, chartInstance.instanceNumber);
}

static void init_script_number_translation(uint32_T c2_machineNumber, uint32_T
 c2_chartNumber)
{
}

static const mxArray *c2_sf_marshall(void *c2_chartInstance, void *c2_u)
{
  const mxArray *c2_y = NULL;
  int32_T c2_i6;
  int32_T c2_i7;
  real_T c2_b_u[4];
  const mxArray *c2_b_y = NULL;
  c2_y = NULL;
  for(c2_i6 = 0; c2_i6 < 2; c2_i6 = c2_i6 + 1) {
    for(c2_i7 = 0; c2_i7 < 2; c2_i7 = c2_i7 + 1) {
      c2_b_u[c2_i7 + 2 * c2_i6] = (*((real_T (*)[4])c2_u))[c2_i7 + 2 * c2_i6];
    }
  }
  c2_b_y = NULL;
  sf_mex_assign(&c2_b_y, sf_mex_create(&c2_b_u, "y", 0, 0U, 1U, 2, 2, 2));
  sf_mex_assign(&c2_y, c2_b_y);
  return c2_y;
}

static const mxArray *c2_b_sf_marshall(void *c2_chartInstance, void *c2_u)
{
  const mxArray *c2_y = NULL;
  real_T c2_b_u;
  const mxArray *c2_b_y = NULL;
  c2_y = NULL;
  c2_b_u = *((real_T *)c2_u);
  c2_b_y = NULL;
  sf_mex_assign(&c2_b_y, sf_mex_create(&c2_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c2_y, c2_b_y);
  return c2_y;
}

static const mxArray *c2_c_sf_marshall(void *c2_chartInstance, void *c2_u)
{
  const mxArray *c2_y = NULL;
  real_T c2_b_u;
  const mxArray *c2_b_y = NULL;
  c2_y = NULL;
  c2_b_u = *((real_T *)c2_u);
  c2_b_y = NULL;
  sf_mex_assign(&c2_b_y, sf_mex_create(&c2_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c2_y, c2_b_y);
  return c2_y;
}

const mxArray *sf_c2_Lyap_uisng_Simulink_get_eml_resolved_functions_info(void)
{
  const mxArray *c2_nameCaptureInfo = NULL;
  c2_ResolvedFunctionInfo c2_info[53];
  const mxArray *c2_m0 = NULL;
  int32_T c2_i8;
  c2_ResolvedFunctionInfo *c2_r0;
  c2_nameCaptureInfo = NULL;
  c2_info_helper(c2_info);
  sf_mex_assign(&c2_m0, sf_mex_createstruct("nameCaptureInfo", 1, 53));
  for(c2_i8 = 0; c2_i8 < 53; c2_i8 = c2_i8 + 1) {
    c2_r0 = &c2_info[c2_i8];
    sf_mex_addfield(c2_m0, sf_mex_create(c2_r0->context, "nameCaptureInfo", 13,
      0U, 0U, 2, 1, strlen(c2_r0->context)), "context",
     "nameCaptureInfo", c2_i8);
    sf_mex_addfield(c2_m0, sf_mex_create(c2_r0->name, "nameCaptureInfo", 13, 0U,
      0U, 2, 1, strlen(c2_r0->name)), "name",
     "nameCaptureInfo", c2_i8);
    sf_mex_addfield(c2_m0, sf_mex_create(c2_r0->dominantType, "nameCaptureInfo",
      13, 0U, 0U, 2, 1, strlen(c2_r0->dominantType)),
     "dominantType", "nameCaptureInfo", c2_i8);
    sf_mex_addfield(c2_m0, sf_mex_create(c2_r0->resolved, "nameCaptureInfo", 13,
      0U, 0U, 2, 1, strlen(c2_r0->resolved)), "resolved",
     "nameCaptureInfo", c2_i8);
    sf_mex_addfield(c2_m0, sf_mex_create(&c2_r0->fileLength, "nameCaptureInfo",
      7, 0U, 0U, 0), "fileLength", "nameCaptureInfo", c2_i8);
    sf_mex_addfield(c2_m0, sf_mex_create(&c2_r0->fileTime1, "nameCaptureInfo",
      7, 0U, 0U, 0), "fileTime1", "nameCaptureInfo", c2_i8);
    sf_mex_addfield(c2_m0, sf_mex_create(&c2_r0->fileTime2, "nameCaptureInfo",
      7, 0U, 0U, 0), "fileTime2", "nameCaptureInfo", c2_i8);
  }
  sf_mex_assign(&c2_nameCaptureInfo, c2_m0);
  return c2_nameCaptureInfo;
}

static void c2_info_helper(c2_ResolvedFunctionInfo c2_info[53])
{
  c2_info[0].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c2_info[0].name = "isfloat";
  c2_info[0].dominantType = "double";
  c2_info[0].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isfloat.m";
  c2_info[0].fileLength = 182U;
  c2_info[0].fileTime1 = 1160446620U;
  c2_info[0].fileTime2 = 0U;
  c2_info[1].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c2_info[1].name = "eml_assert_valid_size_arg";
  c2_info[1].dominantType = "double";
  c2_info[1].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m";
  c2_info[1].fileLength = 1097U;
  c2_info[1].fileTime1 = 1163970788U;
  c2_info[1].fileTime2 = 0U;
  c2_info[2].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c2_info[2].name = "eml_is_integer_class";
  c2_info[2].dominantType = "char";
  c2_info[2].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_is_integer_class.m";
  c2_info[2].fileLength = 462U;
  c2_info[2].fileTime1 = 1160446744U;
  c2_info[2].fileTime2 = 0U;
  c2_info[3].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/trace.m";
  c2_info[3].name = "isvector";
  c2_info[3].dominantType = "double";
  c2_info[3].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isvector.m";
  c2_info[3].fileLength = 284U;
  c2_info[3].fileTime1 = 1160446706U;
  c2_info[3].fileTime2 = 0U;
  c2_info[4].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/trace.m";
  c2_info[4].name = "cast";
  c2_info[4].dominantType = "double";
  c2_info[4].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/cast.m";
  c2_info[4].fileLength = 907U;
  c2_info[4].fileTime1 = 1160446618U;
  c2_info[4].fileTime2 = 0U;
  c2_info[5].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/trace.m";
  c2_info[5].name = "plus";
  c2_info[5].dominantType = "double";
  c2_info[5].resolved = "[B]plus";
  c2_info[5].fileLength = 0U;
  c2_info[5].fileTime1 = 0U;
  c2_info[5].fileTime2 = 0U;
  c2_info[6].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/trace.m";
  c2_info[6].name = "isempty";
  c2_info[6].dominantType = "double";
  c2_info[6].resolved = "[B]isempty";
  c2_info[6].fileLength = 0U;
  c2_info[6].fileTime1 = 0U;
  c2_info[6].fileTime2 = 0U;
  c2_info[7].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c2_info[7].name = "eml_is_float_class";
  c2_info[7].dominantType = "char";
  c2_info[7].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_is_float_class.m";
  c2_info[7].fileLength = 273U;
  c2_info[7].fileTime1 = 1160446744U;
  c2_info[7].fileTime2 = 0U;
  c2_info[8].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/intmax.m";
  c2_info[8].name = "int32";
  c2_info[8].dominantType = "double";
  c2_info[8].resolved = "[B]int32";
  c2_info[8].fileLength = 0U;
  c2_info[8].fileTime1 = 0U;
  c2_info[8].fileTime2 = 0U;
  c2_info[9].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_check_dim.m";
  c2_info[9].name = "floor";
  c2_info[9].dominantType = "double";
  c2_info[9].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/floor.m";
  c2_info[9].fileLength = 595U;
  c2_info[9].fileTime1 = 1163970736U;
  c2_info[9].fileTime2 = 0U;
  c2_info[10].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/trace.m";
  c2_info[10].name = "min";
  c2_info[10].dominantType = "double";
  c2_info[10].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/datafun/min.m";
  c2_info[10].fileLength = 672U;
  c2_info[10].fileTime1 = 1160446610U;
  c2_info[10].fileTime2 = 0U;
  c2_info[11].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c2_info[11].name = "eq";
  c2_info[11].dominantType = "double";
  c2_info[11].resolved = "[B]eq";
  c2_info[11].fileLength = 0U;
  c2_info[11].fileTime1 = 0U;
  c2_info[11].fileTime2 = 0U;
  c2_info[12].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m/eml_extremum_sub";
  c2_info[12].name = "eml_index_plus";
  c2_info[12].dominantType = "int32";
  c2_info[12].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_index_plus.m";
  c2_info[12].fileLength = 317U;
  c2_info[12].fileTime1 = 1174438448U;
  c2_info[12].fileTime2 = 0U;
  c2_info[13].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_numel.m";
  c2_info[13].name = "numel";
  c2_info[13].dominantType = "double";
  c2_info[13].resolved = "[B]numel";
  c2_info[13].fileLength = 0U;
  c2_info[13].fileTime1 = 0U;
  c2_info[13].fileTime2 = 0U;
  c2_info[14].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m/eml_extremum_sub";
  c2_info[14].name = "isnan";
  c2_info[14].dominantType = "double";
  c2_info[14].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isnan.m";
  c2_info[14].fileLength = 514U;
  c2_info[14].fileTime1 = 1160446704U;
  c2_info[14].fileTime2 = 0U;
  c2_info[15].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datafun/min.m";
  c2_info[15].name = "eml_min_or_max";
  c2_info[15].dominantType = "char";
  c2_info[15].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m";
  c2_info[15].fileLength = 7178U;
  c2_info[15].fileTime1 = 1163970800U;
  c2_info[15].fileTime2 = 0U;
  c2_info[16].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isnumeric.m";
  c2_info[16].name = "isa";
  c2_info[16].dominantType = "double";
  c2_info[16].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c2_info[16].fileLength = 791U;
  c2_info[16].fileTime1 = 1160446618U;
  c2_info[16].fileTime2 = 0U;
  c2_info[17].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/false.m";
  c2_info[17].name = "logical";
  c2_info[17].dominantType = "double";
  c2_info[17].resolved = "[B]logical";
  c2_info[17].fileLength = 0U;
  c2_info[17].fileTime1 = 0U;
  c2_info[17].fileTime2 = 0U;
  c2_info[18].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m";
  c2_info[18].name = "eml_set_singleton_dim";
  c2_info[18].dominantType = "double";
  c2_info[18].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_set_singleton_dim.m";
  c2_info[18].fileLength = 419U;
  c2_info[18].fileTime1 = 1163970802U;
  c2_info[18].fileTime2 = 0U;
  c2_info[19].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/ndims.m";
  c2_info[19].name = "eml_numel";
  c2_info[19].dominantType = "double";
  c2_info[19].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_numel.m";
  c2_info[19].fileLength = 278U;
  c2_info[19].fileTime1 = 1163970802U;
  c2_info[19].fileTime2 = 0U;
  c2_info[20].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_check_dim.m";
  c2_info[20].name = "isscalar";
  c2_info[20].dominantType = "double";
  c2_info[20].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isscalar.m";
  c2_info[20].fileLength = 243U;
  c2_info[20].fileTime1 = 1160446704U;
  c2_info[20].fileTime2 = 0U;
  c2_info[21].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/trace.m";
  c2_info[21].name = "le";
  c2_info[21].dominantType = "double";
  c2_info[21].resolved = "[B]le";
  c2_info[21].fileLength = 0U;
  c2_info[21].fileTime1 = 0U;
  c2_info[21].fileTime2 = 0U;
  c2_info[22].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/false.m";
  c2_info[22].name = "lt";
  c2_info[22].dominantType = "double";
  c2_info[22].resolved = "[B]lt";
  c2_info[22].fileLength = 0U;
  c2_info[22].fileTime1 = 0U;
  c2_info[22].fileTime2 = 0U;
  c2_info[23].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/trace.m";
  c2_info[23].name = "eml_assert";
  c2_info[23].dominantType = "char";
  c2_info[23].resolved = "[B]eml_assert";
  c2_info[23].fileLength = 0U;
  c2_info[23].fileTime1 = 0U;
  c2_info[23].fileTime2 = 0U;
  c2_info[24].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c2_info[24].name = "zeros";
  c2_info[24].dominantType = "double";
  c2_info[24].resolved = "[B]zeros";
  c2_info[24].fileLength = 0U;
  c2_info[24].fileTime1 = 0U;
  c2_info[24].fileTime2 = 0U;
  c2_info[25].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datafun/min.m";
  c2_info[25].name = "nargout";
  c2_info[25].dominantType = "";
  c2_info[25].resolved = "[B]nargout";
  c2_info[25].fileLength = 0U;
  c2_info[25].fileTime1 = 0U;
  c2_info[25].fileTime2 = 0U;
  c2_info[26].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/trace.m";
  c2_info[26].name = "nargin";
  c2_info[26].dominantType = "";
  c2_info[26].resolved = "[B]nargin";
  c2_info[26].fileLength = 0U;
  c2_info[26].fileTime1 = 0U;
  c2_info[26].fileTime2 = 0U;
  c2_info[27].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m";
  c2_info[27].name = "isreal";
  c2_info[27].dominantType = "double";
  c2_info[27].resolved = "[B]isreal";
  c2_info[27].fileLength = 0U;
  c2_info[27].fileTime1 = 0U;
  c2_info[27].fileTime2 = 0U;
  c2_info[28].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/floor.m";
  c2_info[28].name = "isinteger";
  c2_info[28].dominantType = "double";
  c2_info[28].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isinteger.m";
  c2_info[28].fileLength = 254U;
  c2_info[28].fileTime1 = 1160446620U;
  c2_info[28].fileTime2 = 0U;
  c2_info[29].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/trace.m";
  c2_info[29].name = "gt";
  c2_info[29].dominantType = "double";
  c2_info[29].resolved = "[B]gt";
  c2_info[29].fileLength = 0U;
  c2_info[29].fileTime1 = 0U;
  c2_info[29].fileTime2 = 0U;
  c2_info[30].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/intmax.m";
  c2_info[30].name = "not";
  c2_info[30].dominantType = "logical";
  c2_info[30].resolved = "[B]not";
  c2_info[30].fileLength = 0U;
  c2_info[30].fileTime1 = 0U;
  c2_info[30].fileTime2 = 0U;
  c2_info[31].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c2_info[31].name = "imag";
  c2_info[31].dominantType = "double";
  c2_info[31].resolved = "[B]imag";
  c2_info[31].fileLength = 0U;
  c2_info[31].fileTime1 = 0U;
  c2_info[31].fileTime2 = 0U;
  c2_info[32].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m";
  c2_info[32].name = "eml_nonsingleton_dim";
  c2_info[32].dominantType = "double";
  c2_info[32].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_nonsingleton_dim.m";
  c2_info[32].fileLength = 454U;
  c2_info[32].fileTime1 = 1160446750U;
  c2_info[32].fileTime2 = 0U;
  c2_info[33].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c2_info[33].name = "isstruct";
  c2_info[33].dominantType = "double";
  c2_info[33].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isstruct.m";
  c2_info[33].fileLength = 179U;
  c2_info[33].fileTime1 = 1160446624U;
  c2_info[33].fileTime2 = 0U;
  c2_info[34].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c2_info[34].name = "false";
  c2_info[34].dominantType = "";
  c2_info[34].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/false.m";
  c2_info[34].fileLength = 631U;
  c2_info[34].fileTime1 = 1163970766U;
  c2_info[34].fileTime2 = 0U;
  c2_info[35].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isscalar.m";
  c2_info[35].name = "length";
  c2_info[35].dominantType = "double";
  c2_info[35].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/length.m";
  c2_info[35].fileLength = 347U;
  c2_info[35].fileTime1 = 1163970770U;
  c2_info[35].fileTime2 = 0U;
  c2_info[36].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/ndims.m";
  c2_info[36].name = "size";
  c2_info[36].dominantType = "double";
  c2_info[36].resolved = "[B]size";
  c2_info[36].fileLength = 0U;
  c2_info[36].fileTime1 = 0U;
  c2_info[36].fileTime2 = 0U;
  c2_info[37].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_check_dim.m";
  c2_info[37].name = "eml_index_class";
  c2_info[37].dominantType = "";
  c2_info[37].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_index_class.m";
  c2_info[37].fileLength = 953U;
  c2_info[37].fileTime1 = 1160446742U;
  c2_info[37].fileTime2 = 0U;
  c2_info[38].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_nonsingleton_dim.m";
  c2_info[38].name = "ne";
  c2_info[38].dominantType = "double";
  c2_info[38].resolved = "[B]ne";
  c2_info[38].fileLength = 0U;
  c2_info[38].fileTime1 = 0U;
  c2_info[38].fileTime2 = 0U;
  c2_info[39].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m";
  c2_info[39].name = "ones";
  c2_info[39].dominantType = "double";
  c2_info[39].resolved = "[B]ones";
  c2_info[39].fileLength = 0U;
  c2_info[39].fileTime1 = 0U;
  c2_info[39].fileTime2 = 0U;
  c2_info[40].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/cast.m";
  c2_info[40].name = "double";
  c2_info[40].dominantType = "double";
  c2_info[40].resolved = "[B]double";
  c2_info[40].fileLength = 0U;
  c2_info[40].fileTime1 = 0U;
  c2_info[40].fileTime2 = 0U;
  c2_info[41].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_is_float_class.m";
  c2_info[41].name = "ischar";
  c2_info[41].dominantType = "char";
  c2_info[41].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/strfun/ischar.m";
  c2_info[41].fileLength = 244U;
  c2_info[41].fileTime1 = 1160446834U;
  c2_info[41].fileTime2 = 0U;
  c2_info[42].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c2_info[42].name = "real";
  c2_info[42].dominantType = "double";
  c2_info[42].resolved = "[B]real";
  c2_info[42].fileLength = 0U;
  c2_info[42].fileTime1 = 0U;
  c2_info[42].fileTime2 = 0U;
  c2_info[43].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c2_info[43].name = "strcmp";
  c2_info[43].dominantType = "char";
  c2_info[43].resolved = "[B]strcmp";
  c2_info[43].fileLength = 0U;
  c2_info[43].fileTime1 = 0U;
  c2_info[43].fileTime2 = 0U;
  c2_info[44].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/cast.m";
  c2_info[44].name = "ge";
  c2_info[44].dominantType = "double";
  c2_info[44].resolved = "[B]ge";
  c2_info[44].fileLength = 0U;
  c2_info[44].fileTime1 = 0U;
  c2_info[44].fileTime2 = 0U;
  c2_info[45].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m";
  c2_info[45].name = "eml_alloc";
  c2_info[45].dominantType = "double";
  c2_info[45].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c2_info[45].fileLength = 2151U;
  c2_info[45].fileTime1 = 1179464470U;
  c2_info[45].fileTime2 = 0U;
  c2_info[46].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c2_info[46].name = "true";
  c2_info[46].dominantType = "";
  c2_info[46].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/true.m";
  c2_info[46].fileLength = 625U;
  c2_info[46].fileTime1 = 1163970786U;
  c2_info[46].fileTime2 = 0U;
  c2_info[47].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/trace.m";
  c2_info[47].name = "isnumeric";
  c2_info[47].dominantType = "double";
  c2_info[47].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isnumeric.m";
  c2_info[47].fileLength = 250U;
  c2_info[47].fileTime1 = 1160446622U;
  c2_info[47].fileTime2 = 0U;
  c2_info[48].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_check_dim.m";
  c2_info[48].name = "intmax";
  c2_info[48].dominantType = "char";
  c2_info[48].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/intmax.m";
  c2_info[48].fileLength = 1575U;
  c2_info[48].fileTime1 = 1160446696U;
  c2_info[48].fileTime2 = 0U;
  c2_info[49].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m";
  c2_info[49].name = "eml_check_dim";
  c2_info[49].dominantType = "double";
  c2_info[49].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_check_dim.m";
  c2_info[49].fileLength = 1470U;
  c2_info[49].fileTime1 = 1177099718U;
  c2_info[49].fileTime2 = 0U;
  c2_info[50].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/trace.m";
  c2_info[50].name = "ndims";
  c2_info[50].dominantType = "double";
  c2_info[50].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/ndims.m";
  c2_info[50].fileLength = 236U;
  c2_info[50].fileTime1 = 1163970776U;
  c2_info[50].fileTime2 = 0U;
  c2_info[51].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c2_info[51].name = "class";
  c2_info[51].dominantType = "char";
  c2_info[51].resolved = "[B]class";
  c2_info[51].fileLength = 0U;
  c2_info[51].fileTime1 = 0U;
  c2_info[51].fileTime2 = 0U;
  c2_info[52].context = "";
  c2_info[52].name = "trace";
  c2_info[52].dominantType = "double";
  c2_info[52].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/trace.m";
  c2_info[52].fileLength = 741U;
  c2_info[52].fileTime1 = 1163970820U;
  c2_info[52].fileTime2 = 0U;
}

static void init_dsm_address_info(void)
{
}

/* SFunction Glue Code */
void sf_c2_Lyap_uisng_Simulink_get_check_sum(mxArray *plhs[])
{
  ((real_T *)mxGetPr((plhs[0])))[0] = (real_T)(2207375347U);
  ((real_T *)mxGetPr((plhs[0])))[1] = (real_T)(3651140065U);
  ((real_T *)mxGetPr((plhs[0])))[2] = (real_T)(1555117661U);
  ((real_T *)mxGetPr((plhs[0])))[3] = (real_T)(2189990896U);
}

mxArray *sf_c2_Lyap_uisng_Simulink_get_autoinheritance_info(void)
{
  const char *autoinheritanceFields[] =
  {"checksum","inputs","parameters","outputs"};
  mxArray *mxAutoinheritanceInfo =
  mxCreateStructMatrix(1,1,4,autoinheritanceFields);
  {
    mxArray *mxChecksum = mxCreateDoubleMatrix(4,1,mxREAL);
    double *pr = mxGetPr(mxChecksum);
    pr[0] = (double)(3459909523U);
    pr[1] = (double)(2459973442U);
    pr[2] = (double)(613953569U);
    pr[3] = (double)(3305009726U);
    mxSetField(mxAutoinheritanceInfo,0,"checksum",mxChecksum);
  }
  {
    const char *dataFields[] = {"size","type","complexity"};
    mxArray *mxData = mxCreateStructMatrix(1,1,3,dataFields);
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(2);
      pr[1] = (double)(2);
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
    mxSetField(mxAutoinheritanceInfo,0,"inputs",mxData);
  }
  {
    mxSetField(mxAutoinheritanceInfo,0,"parameters",mxCreateDoubleMatrix(0,0,mxREAL));
  }
  {
    const char *dataFields[] = {"size","type","complexity"};
    mxArray *mxData = mxCreateStructMatrix(1,1,3,dataFields);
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
          sf_debug_initialize_chart(_Lyap_uisng_SimulinkMachineNumber_,
         2,
         1,
         1,
         2,
         0,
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
          init_script_number_translation(_Lyap_uisng_SimulinkMachineNumber_,chartInstance.chartNumber);
          sf_debug_set_chart_disable_implicit_casting(_Lyap_uisng_SimulinkMachineNumber_,chartInstance.chartNumber,1);
          sf_debug_set_chart_event_thresholds(_Lyap_uisng_SimulinkMachineNumber_,
           chartInstance.chartNumber,
           0,
           0,
           0);

          {
            unsigned int dimVector[2];
            dimVector[0]= 2;
            dimVector[1]= 2;
            _SFD_SET_DATA_PROPS(0,1,1,0,SF_DOUBLE,2,&(dimVector[0]),0,0,0,0.0,1.0,0,"Pdot",0,c2_sf_marshall);
          }
          _SFD_SET_DATA_PROPS(1,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"stop",0,c2_b_sf_marshall);
          _SFD_STATE_INFO(0,0,2);
          _SFD_CH_SUBSTATE_COUNT(0);
          _SFD_CH_SUBSTATE_DECOMP(0);
        }
        _SFD_CV_INIT_CHART(0,0,0,0);
        {
          _SFD_CV_INIT_STATE(0,0,0,0,0,0,NULL,NULL);
        }

        _SFD_CV_INIT_TRANS(0,0,NULL,NULL,0,NULL);

        /* Initialization of EML Model Coverage */
        _SFD_CV_INIT_EML(0,1,1,0,0,0,0,0);
        _SFD_CV_INIT_EML_FCN(0,0,"eML_blk_kernel",0,-1,178);
        _SFD_CV_INIT_EML_IF(0,0,145,158,-1,177);
        _SFD_TRANS_COV_WTS(0,0,0,1,0);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(0,
           0,NULL,NULL,
           0,NULL,NULL,
           1,NULL,NULL,
           0,NULL,NULL);
        }

        {
          real_T (*c2_Pdot)[4];
          real_T *c2_stop;
          c2_stop = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
          c2_Pdot = (real_T (*)[4])ssGetInputPortSignal(chartInstance.S, 0);
          _SFD_SET_DATA_VALUE_PTR(0U, c2_Pdot);
          _SFD_SET_DATA_VALUE_PTR(1U, c2_stop);
        }
      }
    }
  } else {
    sf_debug_reset_current_state_configuration(_Lyap_uisng_SimulinkMachineNumber_,chartInstance.chartNumber,chartInstance.instanceNumber);
  }
}

static void sf_opaque_initialize_c2_Lyap_uisng_Simulink(void *chartInstanceVar)
{
  chart_debug_initialization(chartInstance.S,0);
  initialize_params_c2_Lyap_uisng_Simulink();
  initialize_c2_Lyap_uisng_Simulink();
}

static void sf_opaque_enable_c2_Lyap_uisng_Simulink(void *chartInstanceVar)
{
  enable_c2_Lyap_uisng_Simulink();
}

static void sf_opaque_disable_c2_Lyap_uisng_Simulink(void *chartInstanceVar)
{
  disable_c2_Lyap_uisng_Simulink();
}

static void sf_opaque_gateway_c2_Lyap_uisng_Simulink(void *chartInstanceVar)
{
  sf_c2_Lyap_uisng_Simulink();
}

static void sf_opaque_terminate_c2_Lyap_uisng_Simulink(void *chartInstanceVar)
{
  if (sim_mode_is_rtw_gen(chartInstance.S) ||
   sim_mode_is_external(chartInstance.S)) {
    sf_clear_rtw_identifier(chartInstance.S);
  }
  finalize_c2_Lyap_uisng_Simulink();
}

extern unsigned int sf_machine_global_initializer_called(void);
static void mdlProcessParameters_c2_Lyap_uisng_Simulink(SimStruct *S)
{
  int i;
  for(i=0;i<ssGetNumRunTimeParams(S);i++) {
    if(ssGetSFcnParamTunable(S,i)) {
      ssUpdateDlgParamAsRunTimeParam(S,i);
    }
  }
  if(sf_machine_global_initializer_called()) {
    initialize_params_c2_Lyap_uisng_Simulink();
  }
}

static void mdlSetWorkWidths_c2_Lyap_uisng_Simulink(SimStruct *S)
{
  if(sim_mode_is_rtw_gen(S) || sim_mode_is_external(S)) {
    int_T chartIsInlinable =
      (int_T)sf_is_chart_inlinable("Lyap_uisng_Simulink",2);
    ssSetStateflowIsInlinable(S,chartIsInlinable);
    ssSetEnableFcnIsTrivial(S,1);
    ssSetDisableFcnIsTrivial(S,1);
    ssSetNotMultipleInlinable(S,sf_rtw_info_uint_prop("Lyap_uisng_Simulink",2,"gatewayCannotBeInlinedMultipleTimes"));
    if(chartIsInlinable) {
      ssSetInputPortOptimOpts(S, 0, SS_REUSABLE_AND_LOCAL);
      sf_mark_chart_expressionable_inputs(S,"Lyap_uisng_Simulink",2,1);
      sf_mark_chart_reusable_outputs(S,"Lyap_uisng_Simulink",2,1);
    }
    sf_set_rtw_dwork_info(S,"Lyap_uisng_Simulink",2);
    ssSetHasSubFunctions(S,!(chartIsInlinable));
    ssSetOptions(S,ssGetOptions(S)|SS_OPTION_WORKS_WITH_CODE_REUSE);
  }

  ssSetChecksum0(S,(3785205195U));
  ssSetChecksum1(S,(1546494379U));
  ssSetChecksum2(S,(2833134255U));
  ssSetChecksum3(S,(2471020516U));

  ssSetmdlDerivatives(S, NULL);

  ssSetExplicitFCSSCtrl(S,1);
}

static void mdlRTW_c2_Lyap_uisng_Simulink(SimStruct *S)
{
  if(sim_mode_is_rtw_gen(S)) {
    sf_write_symbol_mapping(S, "Lyap_uisng_Simulink", 2);
    ssWriteRTWStrParam(S, "StateflowChartType", "Embedded MATLAB");
  }
}

static void mdlStart_c2_Lyap_uisng_Simulink(SimStruct *S)
{
  chartInstance.chartInfo.chartInstance = NULL;
  chartInstance.chartInfo.isEMLChart = 1;
  chartInstance.chartInfo.chartInitialized = 0;
  chartInstance.chartInfo.sFunctionGateway =
    sf_opaque_gateway_c2_Lyap_uisng_Simulink;
  chartInstance.chartInfo.initializeChart =
    sf_opaque_initialize_c2_Lyap_uisng_Simulink;
  chartInstance.chartInfo.terminateChart =
    sf_opaque_terminate_c2_Lyap_uisng_Simulink;
  chartInstance.chartInfo.enableChart = sf_opaque_enable_c2_Lyap_uisng_Simulink;
  chartInstance.chartInfo.disableChart =
    sf_opaque_disable_c2_Lyap_uisng_Simulink;
  chartInstance.chartInfo.zeroCrossings = NULL;
  chartInstance.chartInfo.outputs = NULL;
  chartInstance.chartInfo.derivatives = NULL;
  chartInstance.chartInfo.mdlRTW = mdlRTW_c2_Lyap_uisng_Simulink;
  chartInstance.chartInfo.mdlStart = mdlStart_c2_Lyap_uisng_Simulink;
  chartInstance.chartInfo.mdlSetWorkWidths =
    mdlSetWorkWidths_c2_Lyap_uisng_Simulink;
  chartInstance.chartInfo.extModeExec = NULL;
  chartInstance.chartInfo.restoreLastMajorStepConfiguration = NULL;
  chartInstance.chartInfo.restoreBeforeLastMajorStepConfiguration = NULL;
  chartInstance.chartInfo.storeCurrentConfiguration = NULL;
  chartInstance.S = S;
  ssSetUserData(S,(void *)(&(chartInstance.chartInfo))); /* register the chart instance with simstruct */

  if(!sim_mode_is_rtw_gen(S)) {
    init_dsm_address_info();
  }
  chart_debug_initialization(S,1);
}

void c2_Lyap_uisng_Simulink_method_dispatcher(SimStruct *S, int_T method, void
 *data)
{
  switch (method) {
   case SS_CALL_MDL_START:
    mdlStart_c2_Lyap_uisng_Simulink(S);
    break;
   case SS_CALL_MDL_SET_WORK_WIDTHS:
    mdlSetWorkWidths_c2_Lyap_uisng_Simulink(S);
    break;
   case SS_CALL_MDL_PROCESS_PARAMETERS:
    mdlProcessParameters_c2_Lyap_uisng_Simulink(S);
    break;
   default:
    /* Unhandled method */
    sf_mex_error_message("Stateflow Internal Error:\n"
     "Error calling c2_Lyap_uisng_Simulink_method_dispatcher.\n"
     "Can't handle method %d.\n", method);
    break;
  }
}

