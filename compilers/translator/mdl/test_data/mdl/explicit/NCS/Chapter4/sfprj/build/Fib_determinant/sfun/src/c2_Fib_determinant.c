/* Include files */
#include "Fib_determinant_sfun.h"
#include "c2_Fib_determinant.h"
#define CHARTINSTANCE_CHARTNUMBER       (chartInstance.chartNumber)
#define CHARTINSTANCE_INSTANCENUMBER    (chartInstance.instanceNumber)
#include "Fib_determinant_sfun_debug_macros.h"

/* Type Definitions */

/* Named Constants */
#define c2_IN_NO_ACTIVE_CHILD           (0)

/* Variable Declarations */

/* Variable Definitions */
static SFc2_Fib_determinantInstanceStruct chartInstance;

/* Function Declarations */
static void initialize_c2_Fib_determinant(void);
static void initialize_params_c2_Fib_determinant(void);
static void enable_c2_Fib_determinant(void);
static void disable_c2_Fib_determinant(void);
static void finalize_c2_Fib_determinant(void);
static void sf_c2_Fib_determinant(void);
static void init_script_number_translation(uint32_T c2_machineNumber, uint32_T
 c2_chartNumber);
static const mxArray *c2_sf_marshall(void *c2_chartInstance, void *c2_u);
static const mxArray *c2_b_sf_marshall(void *c2_chartInstance, void *c2_u);
static void c2_info_helper(c2_ResolvedFunctionInfo c2_info[72]);
static void init_dsm_address_info(void);

/* Function Definitions */
static void initialize_c2_Fib_determinant(void)
{
  _sfTime_ = (real_T)ssGetT(chartInstance.S);
  chartInstance.c2_is_active_c2_Fib_determinant = 0U;
}

static void initialize_params_c2_Fib_determinant(void)
{
}

static void enable_c2_Fib_determinant(void)
{
}

static void disable_c2_Fib_determinant(void)
{
}

static void finalize_c2_Fib_determinant(void)
{
}

static void sf_c2_Fib_determinant(void)
{
  int32_T c2_i0;
  int32_T c2_i1;
  uint8_T c2_previousEvent;
  int32_T c2_i2;
  int32_T c2_i3;
  real_T c2_u[4];
  real_T c2_d;
  int32_T c2_i4;
  int32_T c2_i5;
  real_T c2_x[4];
  int32_T c2_i6;
  int32_T c2_i7;
  real_T c2_A[4];
  int32_T c2_i8;
  int32_T c2_i9;
  real_T c2_b_x[4];
  int32_T c2_i10;
  real_T c2_pivot[2];
  boolean_T c2_isodd;
  real_T c2_k;
  real_T c2_p;
  real_T c2_c_x;
  real_T c2_y;
  real_T c2_d_x;
  real_T c2_b_y;
  real_T c2_maxval;
  real_T c2_i;
  real_T c2_e_x;
  real_T c2_c_y;
  real_T c2_f_x;
  real_T c2_d_y;
  real_T c2_rtemp;
  real_T c2_d0;
  real_T c2_a;
  real_T c2_b_a;
  real_T c2_temp;
  real_T c2_ptemp;
  real_T c2_b_A;
  real_T c2_B;
  real_T c2_g_x;
  real_T c2_e_y;
  real_T c2_f_y;
  int32_T c2_i11;
  int32_T c2_i12;
  boolean_T c2_b_isodd;
  real_T *c2_b_d;
  real_T (*c2_b_u)[4];
  c2_b_u = (real_T (*)[4])ssGetInputPortSignal(chartInstance.S, 0);
  c2_b_d = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
  _sfTime_ = (real_T)ssGetT(chartInstance.S);
  for(c2_i0 = 0; c2_i0 < 2; c2_i0 = c2_i0 + 1) {
    for(c2_i1 = 0; c2_i1 < 2; c2_i1 = c2_i1 + 1) {
      _SFD_DATA_RANGE_CHECK((*c2_b_u)[c2_i1 + 2 * c2_i0], 0U);
    }
  }
  _SFD_DATA_RANGE_CHECK(*c2_b_d, 1U);
  c2_previousEvent = _sfEvent_;
  _sfEvent_ = CALL_EVENT;
  _SFD_CC_CALL(CHART_ENTER_DURING_FUNCTION_TAG,0);
  for(c2_i2 = 0; c2_i2 < 2; c2_i2 = c2_i2 + 1) {
    for(c2_i3 = 0; c2_i3 < 2; c2_i3 = c2_i3 + 1) {
      c2_u[c2_i3 + 2 * c2_i2] = (*c2_b_u)[c2_i3 + 2 * c2_i2];
    }
  }
  sf_debug_symbol_scope_push(2U, 0U);
  sf_debug_symbol_scope_add("d", &c2_d, c2_b_sf_marshall);
  sf_debug_symbol_scope_add("u", &c2_u, c2_sf_marshall);
  CV_EML_FCN(0, 0);
  /*  This block supports an embeddable subset of the MATLAB language. */
  /*  See the help menu for details.  */
  /*  For releases before R2006b use the following: */
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,6);
  c2_d = c2_u[0] * c2_u[3] - c2_u[2] * c2_u[1];
  /*  Release 2006b and later support the determinant */
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,9);
  for(c2_i4 = 0; c2_i4 < 2; c2_i4 = c2_i4 + 1) {
    for(c2_i5 = 0; c2_i5 < 2; c2_i5 = c2_i5 + 1) {
      c2_x[c2_i5 + 2 * c2_i4] = c2_u[c2_i5 + 2 * c2_i4];
    }
  }
  for(c2_i6 = 0; c2_i6 < 2; c2_i6 = c2_i6 + 1) {
    for(c2_i7 = 0; c2_i7 < 2; c2_i7 = c2_i7 + 1) {
      c2_A[c2_i7 + 2 * c2_i6] = c2_x[c2_i7 + 2 * c2_i6];
    }
  }
  for(c2_i8 = 0; c2_i8 < 2; c2_i8 = c2_i8 + 1) {
    for(c2_i9 = 0; c2_i9 < 2; c2_i9 = c2_i9 + 1) {
      c2_b_x[c2_i9 + 2 * c2_i8] = c2_A[c2_i9 + 2 * c2_i8];
    }
  }
  for(c2_i10 = 0; c2_i10 < 2; c2_i10 = c2_i10 + 1) {
    c2_pivot[c2_i10] = 1.0 + (real_T)c2_i10;
  }
  c2_isodd = 0U;
  c2_k = 1.0;
  c2_p = c2_k;
  c2_c_x = 0.0;
  c2_y = fabs(c2_c_x);
  c2_d_x = c2_b_x[0];
  c2_b_y = fabs(c2_d_x);
  c2_maxval = c2_b_y + c2_y;
  c2_i = 2.0;
  c2_e_x = 0.0;
  c2_c_y = fabs(c2_e_x);
  c2_f_x = c2_b_x[1];
  c2_d_y = fabs(c2_f_x);
  c2_rtemp = c2_d_y + c2_c_y;
  if(c2_rtemp > c2_maxval) {
    c2_p = c2_i;
  }
  if(c2_p != c2_k) {
    c2_d0 = 1.0;
    for(c2_a = c2_d0; c2_a <= 2.0; c2_a = c2_a + 1.0) {
      c2_b_a = c2_a;
      c2_temp = c2_b_x[((int32_T)_SFD_EML_ARRAY_BOUNDS_CHECK("A",
        (int32_T)_SFD_INTEGER_CHECK("p", c2_p), 1, 2, 1, 0) - 1) + 2 * ((int32_T
        )_SFD_EML_ARRAY_BOUNDS_CHECK("A", (int32_T)_SFD_INTEGER_CHECK("a",
         c2_b_a), 1, 2, 2, 0) - 1)];
      c2_b_x[((int32_T)_SFD_EML_ARRAY_BOUNDS_CHECK("A",
        (int32_T)_SFD_INTEGER_CHECK("p", c2_p), 1, 2, 1, 0) - 1) + 2 * ((int32_T)
       _SFD_EML_ARRAY_BOUNDS_CHECK("A", (int32_T)_SFD_INTEGER_CHECK("a",
         c2_b_a), 1, 2, 2, 0) - 1)] = c2_b_x[2 * ((int32_T)
        _SFD_EML_ARRAY_BOUNDS_CHECK("A", (int32_T)_SFD_INTEGER_CHECK("a",
         c2_b_a), 1, 2, 2, 0) - 1)];
      c2_b_x[2 * ((int32_T)_SFD_EML_ARRAY_BOUNDS_CHECK("A",
        (int32_T)_SFD_INTEGER_CHECK("a", c2_b_a), 1, 2, 2, 0) - 1)] = c2_temp;
    }
    c2_ptemp = c2_pivot[0];
    c2_pivot[0] = c2_pivot[(int32_T)_SFD_EML_ARRAY_BOUNDS_CHECK("pivot",
     (int32_T)_SFD_INTEGER_CHECK("p", c2_p), 1, 2, 1, 0) - 1];
    c2_pivot[(int32_T)_SFD_EML_ARRAY_BOUNDS_CHECK("pivot",
     (int32_T)_SFD_INTEGER_CHECK("p", c2_p), 1, 2, 1, 0) - 1] = c2_ptemp;
    c2_isodd = !c2_isodd;
  }
  if(c2_b_x[0] != 0.0) {
    c2_b_A = c2_b_x[1];
    c2_B = c2_b_x[0];
    c2_g_x = c2_b_A;
    c2_e_y = c2_B;
    c2_f_y = c2_g_x / c2_e_y;
    c2_b_x[1] = c2_f_y;
  }
  c2_b_x[3] = c2_b_x[3] - c2_b_x[1] * c2_b_x[2];
  for(c2_i11 = 0; c2_i11 < 2; c2_i11 = c2_i11 + 1) {
    for(c2_i12 = 0; c2_i12 < 2; c2_i12 = c2_i12 + 1) {
      c2_x[c2_i12 + 2 * c2_i11] = c2_b_x[c2_i12 + 2 * c2_i11];
    }
  }
  c2_b_isodd = c2_isodd;
  c2_d = c2_x[0];
  c2_d = c2_d * c2_x[3];
  if(c2_b_isodd) {
    c2_d = -c2_d;
  }
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,-9);
  sf_debug_symbol_scope_pop();
  *c2_b_d = c2_d;
  _SFD_CC_CALL(EXIT_OUT_OF_FUNCTION_TAG,0);
  _sfEvent_ = c2_previousEvent;
  sf_debug_check_for_state_inconsistency(_Fib_determinantMachineNumber_,
   chartInstance.chartNumber, chartInstance.instanceNumber);
}

static void init_script_number_translation(uint32_T c2_machineNumber, uint32_T
 c2_chartNumber)
{
}

static const mxArray *c2_sf_marshall(void *c2_chartInstance, void *c2_u)
{
  const mxArray *c2_y = NULL;
  int32_T c2_i13;
  int32_T c2_i14;
  real_T c2_b_u[4];
  const mxArray *c2_b_y = NULL;
  c2_y = NULL;
  for(c2_i13 = 0; c2_i13 < 2; c2_i13 = c2_i13 + 1) {
    for(c2_i14 = 0; c2_i14 < 2; c2_i14 = c2_i14 + 1) {
      c2_b_u[c2_i14 + 2 * c2_i13] = (*((real_T (*)[4])c2_u))[c2_i14 + 2 *
        c2_i13];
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

const mxArray *sf_c2_Fib_determinant_get_eml_resolved_functions_info(void)
{
  const mxArray *c2_nameCaptureInfo = NULL;
  c2_ResolvedFunctionInfo c2_info[72];
  c2_ResolvedFunctionInfo (*c2_b_info)[72];
  const mxArray *c2_m0 = NULL;
  int32_T c2_i15;
  c2_ResolvedFunctionInfo *c2_r0;
  c2_nameCaptureInfo = NULL;
  c2_info_helper(c2_info);
  c2_b_info = &c2_info;
  (*c2_b_info)[64].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  (*c2_b_info)[64].name = "eml_assert_valid_size_arg";
  (*c2_b_info)[64].dominantType = "double";
  (*c2_b_info)[64].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m";
  (*c2_b_info)[64].fileLength = 1097U;
  (*c2_b_info)[64].fileTime1 = 1163970788U;
  (*c2_b_info)[64].fileTime2 = 0U;
  (*c2_b_info)[65].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m";
  (*c2_b_info)[65].name = "lt";
  (*c2_b_info)[65].dominantType = "double";
  (*c2_b_info)[65].resolved = "[B]lt";
  (*c2_b_info)[65].fileLength = 0U;
  (*c2_b_info)[65].fileTime1 = 0U;
  (*c2_b_info)[65].fileTime2 = 0U;
  (*c2_b_info)[66].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m/is_flint_colon";
  (*c2_b_info)[66].name = "max";
  (*c2_b_info)[66].dominantType = "double";
  (*c2_b_info)[66].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datafun/max.m";
  (*c2_b_info)[66].fileLength = 672U;
  (*c2_b_info)[66].fileTime1 = 1160446606U;
  (*c2_b_info)[66].fileTime2 = 0U;
  (*c2_b_info)[67].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/ndims.m";
  (*c2_b_info)[67].name = "eml_numel";
  (*c2_b_info)[67].dominantType = "double";
  (*c2_b_info)[67].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_numel.m";
  (*c2_b_info)[67].fileLength = 278U;
  (*c2_b_info)[67].fileTime1 = 1163970802U;
  (*c2_b_info)[67].fileTime2 = 0U;
  (*c2_b_info)[68].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datafun/max.m";
  (*c2_b_info)[68].name = "nargout";
  (*c2_b_info)[68].dominantType = "";
  (*c2_b_info)[68].resolved = "[B]nargout";
  (*c2_b_info)[68].fileLength = 0U;
  (*c2_b_info)[68].fileTime1 = 0U;
  (*c2_b_info)[68].fileTime2 = 0U;
  (*c2_b_info)[69].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/eps.m";
  (*c2_b_info)[69].name = "eml_guarded_nan";
  (*c2_b_info)[69].dominantType = "";
  (*c2_b_info)[69].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_guarded_nan.m";
  (*c2_b_info)[69].fileLength = 549U;
  (*c2_b_info)[69].fileTime1 = 1160446740U;
  (*c2_b_info)[69].fileTime2 = 0U;
  (*c2_b_info)[70].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/det.m";
  (*c2_b_info)[70].name = "eml_lu";
  (*c2_b_info)[70].dominantType = "double";
  (*c2_b_info)[70].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_lu.m";
  (*c2_b_info)[70].fileLength = 2218U;
  (*c2_b_info)[70].fileTime1 = 1177099722U;
  (*c2_b_info)[70].fileTime2 = 0U;
  (*c2_b_info)[71].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  (*c2_b_info)[71].name = "eml_is_integer_class";
  (*c2_b_info)[71].dominantType = "char";
  (*c2_b_info)[71].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_is_integer_class.m";
  (*c2_b_info)[71].fileLength = 462U;
  (*c2_b_info)[71].fileTime1 = 1160446744U;
  (*c2_b_info)[71].fileTime2 = 0U;
  sf_mex_assign(&c2_m0, sf_mex_createstruct("nameCaptureInfo", 1, 72));
  for(c2_i15 = 0; c2_i15 < 72; c2_i15 = c2_i15 + 1) {
    c2_r0 = &c2_info[c2_i15];
    sf_mex_addfield(c2_m0, sf_mex_create(c2_r0->context, "nameCaptureInfo", 13,
      0U, 0U, 2, 1, strlen(c2_r0->context)), "context",
     "nameCaptureInfo", c2_i15);
    sf_mex_addfield(c2_m0, sf_mex_create(c2_r0->name, "nameCaptureInfo", 13, 0U,
      0U, 2, 1, strlen(c2_r0->name)), "name",
     "nameCaptureInfo", c2_i15);
    sf_mex_addfield(c2_m0, sf_mex_create(c2_r0->dominantType, "nameCaptureInfo",
      13, 0U, 0U, 2, 1, strlen(c2_r0->dominantType)),
     "dominantType", "nameCaptureInfo", c2_i15);
    sf_mex_addfield(c2_m0, sf_mex_create(c2_r0->resolved, "nameCaptureInfo", 13,
      0U, 0U, 2, 1, strlen(c2_r0->resolved)), "resolved",
     "nameCaptureInfo", c2_i15);
    sf_mex_addfield(c2_m0, sf_mex_create(&c2_r0->fileLength, "nameCaptureInfo",
      7, 0U, 0U, 0), "fileLength", "nameCaptureInfo", c2_i15);
    sf_mex_addfield(c2_m0, sf_mex_create(&c2_r0->fileTime1, "nameCaptureInfo",
      7, 0U, 0U, 0), "fileTime1", "nameCaptureInfo", c2_i15);
    sf_mex_addfield(c2_m0, sf_mex_create(&c2_r0->fileTime2, "nameCaptureInfo",
      7, 0U, 0U, 0), "fileTime2", "nameCaptureInfo", c2_i15);
  }
  sf_mex_assign(&c2_nameCaptureInfo, c2_m0);
  return c2_nameCaptureInfo;
}

static void c2_info_helper(c2_ResolvedFunctionInfo c2_info[72])
{
  c2_info[0].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c2_info[0].name = "true";
  c2_info[0].dominantType = "";
  c2_info[0].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/true.m";
  c2_info[0].fileLength = 625U;
  c2_info[0].fileTime1 = 1163970786U;
  c2_info[0].fileTime2 = 0U;
  c2_info[1].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m";
  c2_info[1].name = "isreal";
  c2_info[1].dominantType = "double";
  c2_info[1].resolved = "[B]isreal";
  c2_info[1].fileLength = 0U;
  c2_info[1].fileTime1 = 0U;
  c2_info[1].fileTime2 = 0U;
  c2_info[2].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m";
  c2_info[2].name = "eml_scalexp_compatible";
  c2_info[2].dominantType = "double";
  c2_info[2].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_scalexp_compatible.m";
  c2_info[2].fileLength = 422U;
  c2_info[2].fileTime1 = 1160446754U;
  c2_info[2].fileTime2 = 0U;
  c2_info[3].context = "";
  c2_info[3].name = "det";
  c2_info[3].dominantType = "double";
  c2_info[3].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/det.m";
  c2_info[3].fileLength = 542U;
  c2_info[3].fileTime1 = 1160446774U;
  c2_info[3].fileTime2 = 0U;
  c2_info[4].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_guarded_nan.m";
  c2_info[4].name = "nan";
  c2_info[4].dominantType = "char";
  c2_info[4].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/nan.m";
  c2_info[4].fileLength = 1496U;
  c2_info[4].fileTime1 = 1163970774U;
  c2_info[4].fileTime2 = 0U;
  c2_info[5].context = "";
  c2_info[5].name = "mtimes";
  c2_info[5].dominantType = "double";
  c2_info[5].resolved = "[B]mtimes";
  c2_info[5].fileLength = 0U;
  c2_info[5].fileTime1 = 0U;
  c2_info[5].fileTime2 = 0U;
  c2_info[6].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_lu.m";
  c2_info[6].name = "min";
  c2_info[6].dominantType = "double";
  c2_info[6].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/datafun/min.m";
  c2_info[6].fileLength = 672U;
  c2_info[6].fileTime1 = 1160446610U;
  c2_info[6].fileTime2 = 0U;
  c2_info[7].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isfinite.m";
  c2_info[7].name = "isnan";
  c2_info[7].dominantType = "double";
  c2_info[7].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isnan.m";
  c2_info[7].fileLength = 514U;
  c2_info[7].fileTime1 = 1160446704U;
  c2_info[7].fileTime2 = 0U;
  c2_info[8].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/power.m";
  c2_info[8].name = "eml_error";
  c2_info[8].dominantType = "char";
  c2_info[8].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_error.m";
  c2_info[8].fileLength = 585U;
  c2_info[8].fileTime1 = 1177099720U;
  c2_info[8].fileTime2 = 0U;
  c2_info[9].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m";
  c2_info[9].name = "isscalar";
  c2_info[9].dominantType = "double";
  c2_info[9].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isscalar.m";
  c2_info[9].fileLength = 243U;
  c2_info[9].fileTime1 = 1160446704U;
  c2_info[9].fileTime2 = 0U;
  c2_info[10].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/det.m";
  c2_info[10].name = "isempty";
  c2_info[10].dominantType = "double";
  c2_info[10].resolved = "[B]isempty";
  c2_info[10].fileLength = 0U;
  c2_info[10].fileTime1 = 0U;
  c2_info[10].fileTime2 = 0U;
  c2_info[11].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/realmin.m";
  c2_info[11].name = "mpower";
  c2_info[11].dominantType = "double";
  c2_info[11].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mpower.m";
  c2_info[11].fileLength = 3116U;
  c2_info[11].fileTime1 = 1177099746U;
  c2_info[11].fileTime2 = 0U;
  c2_info[12].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c2_info[12].name = "strcmp";
  c2_info[12].dominantType = "char";
  c2_info[12].resolved = "[B]strcmp";
  c2_info[12].fileLength = 0U;
  c2_info[12].fileTime1 = 0U;
  c2_info[12].fileTime2 = 0U;
  c2_info[13].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c2_info[13].name = "cast";
  c2_info[13].dominantType = "double";
  c2_info[13].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/cast.m";
  c2_info[13].fileLength = 907U;
  c2_info[13].fileTime1 = 1160446618U;
  c2_info[13].fileTime2 = 0U;
  c2_info[14].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/ndims.m";
  c2_info[14].name = "size";
  c2_info[14].dominantType = "double";
  c2_info[14].resolved = "[B]size";
  c2_info[14].fileLength = 0U;
  c2_info[14].fileTime1 = 0U;
  c2_info[14].fileTime2 = 0U;
  c2_info[15].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c2_info[15].name = "real";
  c2_info[15].dominantType = "double";
  c2_info[15].resolved = "[B]real";
  c2_info[15].fileLength = 0U;
  c2_info[15].fileTime1 = 0U;
  c2_info[15].fileTime2 = 0U;
  c2_info[16].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/det.m";
  c2_info[16].name = "eml_assert";
  c2_info[16].dominantType = "char";
  c2_info[16].resolved = "[B]eml_assert";
  c2_info[16].fileLength = 0U;
  c2_info[16].fileTime1 = 0U;
  c2_info[16].fileTime2 = 0U;
  c2_info[17].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m/is_flint_colon";
  c2_info[17].name = "eps";
  c2_info[17].dominantType = "double";
  c2_info[17].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/eps.m";
  c2_info[17].fileLength = 1384U;
  c2_info[17].fileTime1 = 1163970764U;
  c2_info[17].fileTime2 = 0U;
  c2_info[18].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m/eml_bin_extremum";
  c2_info[18].name = "eml_index_class";
  c2_info[18].dominantType = "";
  c2_info[18].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_index_class.m";
  c2_info[18].fileLength = 953U;
  c2_info[18].fileTime1 = 1160446742U;
  c2_info[18].fileTime2 = 0U;
  c2_info[19].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mpower.m";
  c2_info[19].name = "power";
  c2_info[19].dominantType = "double";
  c2_info[19].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/power.m";
  c2_info[19].fileLength = 4842U;
  c2_info[19].fileTime1 = 1177099746U;
  c2_info[19].fileTime2 = 0U;
  c2_info[20].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c2_info[20].name = "imag";
  c2_info[20].dominantType = "double";
  c2_info[20].resolved = "[B]imag";
  c2_info[20].fileLength = 0U;
  c2_info[20].fileTime1 = 0U;
  c2_info[20].fileTime2 = 0U;
  c2_info[21].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_lu.m";
  c2_info[21].name = "colon";
  c2_info[21].dominantType = "double";
  c2_info[21].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m";
  c2_info[21].fileLength = 6738U;
  c2_info[21].fileTime1 = 1163970826U;
  c2_info[21].fileTime2 = 0U;
  c2_info[22].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/abs.m";
  c2_info[22].name = "zeros";
  c2_info[22].dominantType = "double";
  c2_info[22].resolved = "[B]zeros";
  c2_info[22].fileLength = 0U;
  c2_info[22].fileTime1 = 0U;
  c2_info[22].fileTime2 = 0U;
  c2_info[23].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/det.m";
  c2_info[23].name = "gt";
  c2_info[23].dominantType = "double";
  c2_info[23].resolved = "[B]gt";
  c2_info[23].fileLength = 0U;
  c2_info[23].fileTime1 = 0U;
  c2_info[23].fileTime2 = 0U;
  c2_info[24].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m";
  c2_info[24].name = "isinteger";
  c2_info[24].dominantType = "double";
  c2_info[24].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isinteger.m";
  c2_info[24].fileLength = 254U;
  c2_info[24].fileTime1 = 1160446620U;
  c2_info[24].fileTime2 = 0U;
  c2_info[25].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/det.m";
  c2_info[25].name = "nargin";
  c2_info[25].dominantType = "";
  c2_info[25].resolved = "[B]nargin";
  c2_info[25].fileLength = 0U;
  c2_info[25].fileTime1 = 0U;
  c2_info[25].fileTime2 = 0U;
  c2_info[26].context = "";
  c2_info[26].name = "minus";
  c2_info[26].dominantType = "double";
  c2_info[26].resolved = "[B]minus";
  c2_info[26].fileLength = 0U;
  c2_info[26].fileTime1 = 0U;
  c2_info[26].fileTime2 = 0U;
  c2_info[27].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m";
  c2_info[27].name = "ge";
  c2_info[27].dominantType = "double";
  c2_info[27].resolved = "[B]ge";
  c2_info[27].fileLength = 0U;
  c2_info[27].fileTime1 = 0U;
  c2_info[27].fileTime2 = 0U;
  c2_info[28].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/det.m";
  c2_info[28].name = "ndims";
  c2_info[28].dominantType = "double";
  c2_info[28].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/ndims.m";
  c2_info[28].fileLength = 236U;
  c2_info[28].fileTime1 = 1163970776U;
  c2_info[28].fileTime2 = 0U;
  c2_info[29].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/false.m";
  c2_info[29].name = "logical";
  c2_info[29].dominantType = "double";
  c2_info[29].resolved = "[B]logical";
  c2_info[29].fileLength = 0U;
  c2_info[29].fileTime1 = 0U;
  c2_info[29].fileTime2 = 0U;
  c2_info[30].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m/is_flint_colon";
  c2_info[30].name = "floor";
  c2_info[30].dominantType = "double";
  c2_info[30].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/floor.m";
  c2_info[30].fileLength = 595U;
  c2_info[30].fileTime1 = 1163970736U;
  c2_info[30].fileTime2 = 0U;
  c2_info[31].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isfloat.m";
  c2_info[31].name = "isa";
  c2_info[31].dominantType = "double";
  c2_info[31].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c2_info[31].fileLength = 791U;
  c2_info[31].fileTime1 = 1160446618U;
  c2_info[31].fileTime2 = 0U;
  c2_info[32].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/eps.m";
  c2_info[32].name = "int32";
  c2_info[32].dominantType = "double";
  c2_info[32].resolved = "[B]int32";
  c2_info[32].fileLength = 0U;
  c2_info[32].fileTime1 = 0U;
  c2_info[32].fileTime2 = 0U;
  c2_info[33].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m/eml_bin_extremum";
  c2_info[33].name = "eml_scalexp_size";
  c2_info[33].dominantType = "double";
  c2_info[33].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_scalexp_size.m";
  c2_info[33].fileLength = 923U;
  c2_info[33].fileTime1 = 1160446756U;
  c2_info[33].fileTime2 = 0U;
  c2_info[34].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c2_info[34].name = "isvector";
  c2_info[34].dominantType = "double";
  c2_info[34].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isvector.m";
  c2_info[34].fileLength = 284U;
  c2_info[34].fileTime1 = 1160446706U;
  c2_info[34].fileTime2 = 0U;
  c2_info[35].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m/is_flint_colon";
  c2_info[35].name = "abs";
  c2_info[35].dominantType = "double";
  c2_info[35].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/abs.m";
  c2_info[35].fileLength = 1031U;
  c2_info[35].fileTime1 = 1163970702U;
  c2_info[35].fileTime2 = 0U;
  c2_info[36].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isscalar.m";
  c2_info[36].name = "length";
  c2_info[36].dominantType = "double";
  c2_info[36].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/length.m";
  c2_info[36].fileLength = 347U;
  c2_info[36].fileTime1 = 1163970770U;
  c2_info[36].fileTime2 = 0U;
  c2_info[37].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c2_info[37].name = "isstruct";
  c2_info[37].dominantType = "double";
  c2_info[37].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isstruct.m";
  c2_info[37].fileLength = 179U;
  c2_info[37].fileTime1 = 1160446624U;
  c2_info[37].fileTime2 = 0U;
  c2_info[38].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c2_info[38].name = "class";
  c2_info[38].dominantType = "char";
  c2_info[38].resolved = "[B]class";
  c2_info[38].fileLength = 0U;
  c2_info[38].fileTime1 = 0U;
  c2_info[38].fileTime2 = 0U;
  c2_info[39].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/eps.m";
  c2_info[39].name = "realmin";
  c2_info[39].dominantType = "";
  c2_info[39].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/realmin.m";
  c2_info[39].fileLength = 649U;
  c2_info[39].fileTime1 = 1160446718U;
  c2_info[39].fileTime2 = 0U;
  c2_info[40].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/abs.m";
  c2_info[40].name = "eml_isa_uint";
  c2_info[40].dominantType = "double";
  c2_info[40].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_isa_uint.m";
  c2_info[40].fileLength = 288U;
  c2_info[40].fileTime1 = 1163970798U;
  c2_info[40].fileTime2 = 0U;
  c2_info[41].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/abs.m";
  c2_info[41].name = "islogical";
  c2_info[41].dominantType = "double";
  c2_info[41].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/islogical.m";
  c2_info[41].fileLength = 186U;
  c2_info[41].fileTime1 = 1160446622U;
  c2_info[41].fileTime2 = 0U;
  c2_info[42].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/cast.m";
  c2_info[42].name = "double";
  c2_info[42].dominantType = "double";
  c2_info[42].resolved = "[B]double";
  c2_info[42].fileLength = 0U;
  c2_info[42].fileTime1 = 0U;
  c2_info[42].fileTime2 = 0U;
  c2_info[43].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c2_info[43].name = "eq";
  c2_info[43].dominantType = "double";
  c2_info[43].resolved = "[B]eq";
  c2_info[43].fileLength = 0U;
  c2_info[43].fileTime1 = 0U;
  c2_info[43].fileTime2 = 0U;
  c2_info[44].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m/eml_bin_extremum";
  c2_info[44].name = "ones";
  c2_info[44].dominantType = "char";
  c2_info[44].resolved = "[B]ones";
  c2_info[44].fileLength = 0U;
  c2_info[44].fileTime1 = 0U;
  c2_info[44].fileTime2 = 0U;
  c2_info[45].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c2_info[45].name = "false";
  c2_info[45].dominantType = "";
  c2_info[45].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/false.m";
  c2_info[45].fileLength = 631U;
  c2_info[45].fileTime1 = 1163970766U;
  c2_info[45].fileTime2 = 0U;
  c2_info[46].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/matfun/det.m";
  c2_info[46].name = "isfloat";
  c2_info[46].dominantType = "double";
  c2_info[46].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isfloat.m";
  c2_info[46].fileLength = 182U;
  c2_info[46].fileTime1 = 1160446620U;
  c2_info[46].fileTime2 = 0U;
  c2_info[47].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datafun/max.m";
  c2_info[47].name = "le";
  c2_info[47].dominantType = "double";
  c2_info[47].resolved = "[B]le";
  c2_info[47].fileLength = 0U;
  c2_info[47].fileTime1 = 0U;
  c2_info[47].fileTime2 = 0U;
  c2_info[48].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isfinite.m";
  c2_info[48].name = "not";
  c2_info[48].dominantType = "logical";
  c2_info[48].resolved = "[B]not";
  c2_info[48].fileLength = 0U;
  c2_info[48].fileTime1 = 0U;
  c2_info[48].fileTime2 = 0U;
  c2_info[49].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m/is_flint_colon";
  c2_info[49].name = "isfinite";
  c2_info[49].dominantType = "double";
  c2_info[49].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isfinite.m";
  c2_info[49].fileLength = 387U;
  c2_info[49].fileTime1 = 1160446702U;
  c2_info[49].fileTime2 = 0U;
  c2_info[50].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c2_info[50].name = "eml_is_float_class";
  c2_info[50].dominantType = "char";
  c2_info[50].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_is_float_class.m";
  c2_info[50].fileLength = 273U;
  c2_info[50].fileTime1 = 1160446744U;
  c2_info[50].fileTime2 = 0U;
  c2_info[51].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_numel.m";
  c2_info[51].name = "numel";
  c2_info[51].dominantType = "double";
  c2_info[51].resolved = "[B]numel";
  c2_info[51].fileLength = 0U;
  c2_info[51].fileTime1 = 0U;
  c2_info[51].fileTime2 = 0U;
  c2_info[52].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c2_info[52].name = "ne";
  c2_info[52].dominantType = "double";
  c2_info[52].resolved = "[B]ne";
  c2_info[52].fileLength = 0U;
  c2_info[52].fileTime1 = 0U;
  c2_info[52].fileTime2 = 0U;
  c2_info[53].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isfinite.m";
  c2_info[53].name = "isinf";
  c2_info[53].dominantType = "double";
  c2_info[53].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isinf.m";
  c2_info[53].fileLength = 514U;
  c2_info[53].fileTime1 = 1160446702U;
  c2_info[53].fileTime2 = 0U;
  c2_info[54].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m/unrounded_npoints";
  c2_info[54].name = "mrdivide";
  c2_info[54].dominantType = "double";
  c2_info[54].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mrdivide.m";
  c2_info[54].fileLength = 653U;
  c2_info[54].fileTime1 = 1160446802U;
  c2_info[54].fileTime2 = 0U;
  c2_info[55].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datafun/max.m";
  c2_info[55].name = "eml_min_or_max";
  c2_info[55].dominantType = "char";
  c2_info[55].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m";
  c2_info[55].fileLength = 7178U;
  c2_info[55].fileTime1 = 1163970800U;
  c2_info[55].fileTime2 = 0U;
  c2_info[56].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/realmin.m";
  c2_info[56].name = "uminus";
  c2_info[56].dominantType = "double";
  c2_info[56].resolved = "[B]uminus";
  c2_info[56].fileLength = 0U;
  c2_info[56].fileTime1 = 0U;
  c2_info[56].fileTime2 = 0U;
  c2_info[57].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m";
  c2_info[57].name = "isnumeric";
  c2_info[57].dominantType = "double";
  c2_info[57].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isnumeric.m";
  c2_info[57].fileLength = 250U;
  c2_info[57].fileTime1 = 1160446622U;
  c2_info[57].fileTime2 = 0U;
  c2_info[58].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isfinite.m";
  c2_info[58].name = "and";
  c2_info[58].dominantType = "logical";
  c2_info[58].resolved = "[B]and";
  c2_info[58].fileLength = 0U;
  c2_info[58].fileTime1 = 0U;
  c2_info[58].fileTime2 = 0U;
  c2_info[59].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mrdivide.m";
  c2_info[59].name = "rdivide";
  c2_info[59].dominantType = "double";
  c2_info[59].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/rdivide.m";
  c2_info[59].fileLength = 4533U;
  c2_info[59].fileTime1 = 1177099748U;
  c2_info[59].fileTime2 = 0U;
  c2_info[60].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/colon.m/checkrange";
  c2_info[60].name = "realmax";
  c2_info[60].dominantType = "char";
  c2_info[60].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/realmax.m";
  c2_info[60].fileLength = 672U;
  c2_info[60].fileTime1 = 1160446716U;
  c2_info[60].fileTime2 = 0U;
  c2_info[61].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c2_info[61].name = "plus";
  c2_info[61].dominantType = "double";
  c2_info[61].resolved = "[B]plus";
  c2_info[61].fileLength = 0U;
  c2_info[61].fileTime1 = 0U;
  c2_info[61].fileTime2 = 0U;
  c2_info[62].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_is_float_class.m";
  c2_info[62].name = "ischar";
  c2_info[62].dominantType = "char";
  c2_info[62].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/strfun/ischar.m";
  c2_info[62].fileLength = 244U;
  c2_info[62].fileTime1 = 1160446834U;
  c2_info[62].fileTime2 = 0U;
  c2_info[63].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_min_or_max.m/eml_bin_extremum";
  c2_info[63].name = "eml_alloc";
  c2_info[63].dominantType = "double";
  c2_info[63].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c2_info[63].fileLength = 2151U;
  c2_info[63].fileTime1 = 1179464470U;
  c2_info[63].fileTime2 = 0U;
}

static void init_dsm_address_info(void)
{
}

/* SFunction Glue Code */
void sf_c2_Fib_determinant_get_check_sum(mxArray *plhs[])
{
  ((real_T *)mxGetPr((plhs[0])))[0] = (real_T)(858259405U);
  ((real_T *)mxGetPr((plhs[0])))[1] = (real_T)(2501850434U);
  ((real_T *)mxGetPr((plhs[0])))[2] = (real_T)(2529172946U);
  ((real_T *)mxGetPr((plhs[0])))[3] = (real_T)(4114925903U);
}

mxArray *sf_c2_Fib_determinant_get_autoinheritance_info(void)
{
  const char *autoinheritanceFields[] =
  {"checksum","inputs","parameters","outputs"};
  mxArray *mxAutoinheritanceInfo =
  mxCreateStructMatrix(1,1,4,autoinheritanceFields);
  {
    mxArray *mxChecksum = mxCreateDoubleMatrix(4,1,mxREAL);
    double *pr = mxGetPr(mxChecksum);
    pr[0] = (double)(589133400U);
    pr[1] = (double)(1083622324U);
    pr[2] = (double)(1033889713U);
    pr[3] = (double)(530004206U);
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
          sf_debug_initialize_chart(_Fib_determinantMachineNumber_,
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
          init_script_number_translation(_Fib_determinantMachineNumber_,chartInstance.chartNumber);
          sf_debug_set_chart_disable_implicit_casting(_Fib_determinantMachineNumber_,chartInstance.chartNumber,1);
          sf_debug_set_chart_event_thresholds(_Fib_determinantMachineNumber_,
           chartInstance.chartNumber,
           0,
           0,
           0);

          {
            unsigned int dimVector[2];
            dimVector[0]= 2;
            dimVector[1]= 2;
            _SFD_SET_DATA_PROPS(0,1,1,0,SF_DOUBLE,2,&(dimVector[0]),0,0,0,0.0,1.0,0,"u",0,c2_sf_marshall);
          }
          _SFD_SET_DATA_PROPS(1,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"d",0,c2_b_sf_marshall);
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
        _SFD_CV_INIT_EML(0,1,0,0,0,0,0,0);
        _SFD_CV_INIT_EML_FCN(0,0,"eML_blk_kernel",0,-1,286);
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
          real_T (*c2_u)[4];
          real_T *c2_d;
          c2_u = (real_T (*)[4])ssGetInputPortSignal(chartInstance.S, 0);
          c2_d = (real_T *)ssGetOutputPortSignal(chartInstance.S, 1);
          _SFD_SET_DATA_VALUE_PTR(0U, c2_u);
          _SFD_SET_DATA_VALUE_PTR(1U, c2_d);
        }
      }
    }
  } else {
    sf_debug_reset_current_state_configuration(_Fib_determinantMachineNumber_,chartInstance.chartNumber,chartInstance.instanceNumber);
  }
}

static void sf_opaque_initialize_c2_Fib_determinant(void *chartInstanceVar)
{
  chart_debug_initialization(chartInstance.S,0);
  initialize_params_c2_Fib_determinant();
  initialize_c2_Fib_determinant();
}

static void sf_opaque_enable_c2_Fib_determinant(void *chartInstanceVar)
{
  enable_c2_Fib_determinant();
}

static void sf_opaque_disable_c2_Fib_determinant(void *chartInstanceVar)
{
  disable_c2_Fib_determinant();
}

static void sf_opaque_gateway_c2_Fib_determinant(void *chartInstanceVar)
{
  sf_c2_Fib_determinant();
}

static void sf_opaque_terminate_c2_Fib_determinant(void *chartInstanceVar)
{
  if (sim_mode_is_rtw_gen(chartInstance.S) ||
   sim_mode_is_external(chartInstance.S)) {
    sf_clear_rtw_identifier(chartInstance.S);
  }
  finalize_c2_Fib_determinant();
}

extern unsigned int sf_machine_global_initializer_called(void);
static void mdlProcessParameters_c2_Fib_determinant(SimStruct *S)
{
  int i;
  for(i=0;i<ssGetNumRunTimeParams(S);i++) {
    if(ssGetSFcnParamTunable(S,i)) {
      ssUpdateDlgParamAsRunTimeParam(S,i);
    }
  }
  if(sf_machine_global_initializer_called()) {
    initialize_params_c2_Fib_determinant();
  }
}

static void mdlSetWorkWidths_c2_Fib_determinant(SimStruct *S)
{
  if(sim_mode_is_rtw_gen(S) || sim_mode_is_external(S)) {
    int_T chartIsInlinable =
      (int_T)sf_is_chart_inlinable("Fib_determinant",2);
    ssSetStateflowIsInlinable(S,chartIsInlinable);
    ssSetEnableFcnIsTrivial(S,1);
    ssSetDisableFcnIsTrivial(S,1);
    ssSetNotMultipleInlinable(S,sf_rtw_info_uint_prop("Fib_determinant",2,"gatewayCannotBeInlinedMultipleTimes"));
    if(chartIsInlinable) {
      ssSetInputPortOptimOpts(S, 0, SS_REUSABLE_AND_LOCAL);
      sf_mark_chart_expressionable_inputs(S,"Fib_determinant",2,1);
      sf_mark_chart_reusable_outputs(S,"Fib_determinant",2,1);
    }
    sf_set_rtw_dwork_info(S,"Fib_determinant",2);
    ssSetHasSubFunctions(S,!(chartIsInlinable));
    ssSetOptions(S,ssGetOptions(S)|SS_OPTION_WORKS_WITH_CODE_REUSE);
  }

  ssSetChecksum0(S,(1628595885U));
  ssSetChecksum1(S,(2593892068U));
  ssSetChecksum2(S,(3223411231U));
  ssSetChecksum3(S,(1805122284U));

  ssSetmdlDerivatives(S, NULL);

  ssSetExplicitFCSSCtrl(S,1);
}

static void mdlRTW_c2_Fib_determinant(SimStruct *S)
{
  if(sim_mode_is_rtw_gen(S)) {
    sf_write_symbol_mapping(S, "Fib_determinant", 2);
    ssWriteRTWStrParam(S, "StateflowChartType", "Embedded MATLAB");
  }
}

static void mdlStart_c2_Fib_determinant(SimStruct *S)
{
  chartInstance.chartInfo.chartInstance = NULL;
  chartInstance.chartInfo.isEMLChart = 1;
  chartInstance.chartInfo.chartInitialized = 0;
  chartInstance.chartInfo.sFunctionGateway =
    sf_opaque_gateway_c2_Fib_determinant;
  chartInstance.chartInfo.initializeChart =
    sf_opaque_initialize_c2_Fib_determinant;
  chartInstance.chartInfo.terminateChart =
    sf_opaque_terminate_c2_Fib_determinant;
  chartInstance.chartInfo.enableChart = sf_opaque_enable_c2_Fib_determinant;
  chartInstance.chartInfo.disableChart = sf_opaque_disable_c2_Fib_determinant;
  chartInstance.chartInfo.zeroCrossings = NULL;
  chartInstance.chartInfo.outputs = NULL;
  chartInstance.chartInfo.derivatives = NULL;
  chartInstance.chartInfo.mdlRTW = mdlRTW_c2_Fib_determinant;
  chartInstance.chartInfo.mdlStart = mdlStart_c2_Fib_determinant;
  chartInstance.chartInfo.mdlSetWorkWidths = mdlSetWorkWidths_c2_Fib_determinant;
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

void c2_Fib_determinant_method_dispatcher(SimStruct *S, int_T method, void *data)
{
  switch (method) {
   case SS_CALL_MDL_START:
    mdlStart_c2_Fib_determinant(S);
    break;
   case SS_CALL_MDL_SET_WORK_WIDTHS:
    mdlSetWorkWidths_c2_Fib_determinant(S);
    break;
   case SS_CALL_MDL_PROCESS_PARAMETERS:
    mdlProcessParameters_c2_Fib_determinant(S);
    break;
   default:
    /* Unhandled method */
    sf_mex_error_message("Stateflow Internal Error:\n"
     "Error calling c2_Fib_determinant_method_dispatcher.\n"
     "Can't handle method %d.\n", method);
    break;
  }
}

